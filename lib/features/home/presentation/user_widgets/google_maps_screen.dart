// ... نفس الاستيرادات اللي عندك
import 'dart:math' as Math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show NetworkAssetBundle;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gahez_egypt/core/utils/constants.dart';
import 'package:gahez_egypt/core/utils/helper.dart';
import 'package:gahez_egypt/core/utils/widgets/custom_button.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hive_flutter/adapters.dart';

import '../../../../core/utils/network/api/network_api.dart';
import '../../data/models/get_all_providers_model/datum.dart';
import '../../domain/entity/current_user_entity.dart';
import '../manager/cubit/get_all_providers_cubit.dart';
import 'provider_card.dart';
import 'service_card.dart';

class GoogleMapScreen extends StatefulWidget {
  const GoogleMapScreen({super.key, this.categoryId});
  final String? categoryId;

  @override
  State<GoogleMapScreen> createState() => _GoogleMapScreenState();
}

class _GoogleMapScreenState extends State<GoogleMapScreen> {
  GoogleMapController? _map;
  static const _cairo = LatLng(30.0444, 31.2357);
  final _initCam = const CameraPosition(target: _cairo, zoom: 12);

  final Set<Marker> _markers = {};
  String? _selectedId;
  final _listCtrl = ScrollController();

  final Map<String, BitmapDescriptor> _iconCache = {};

  // ========= جديد: نص المسافة =========
  String? _selectedDistanceKmText;

  // ========= جديد: جلب موقع المستخدم المخزَّن محلياً =========
  // بدّل أسماء الحقول حسب اللي عندك في constants.dart
  LatLng? _getSavedUserLocation() {
    // أمثلة شائعة—عدّلها لقيمك الفعلية:
    final double? lat = Hive.box<CurrentUserEntity>(
      kCurrentUserBox,
    ).get(kCurrentUserBox)!.latitude; // مثلا
    final double? lng = Hive.box<CurrentUserEntity>(
      kCurrentUserBox,
    ).get(kCurrentUserBox)!.longitude; // مثلا
    if (lat != null && lng != null) return LatLng(lat, lng);
    return null;
  }

  // ========= جديد: حاسبة مسافة Haversine (كم) =========
  double _haversineKm(LatLng a, LatLng b) {
    const R = 6371.0; // نصف قطر الأرض كم
    final dLat = _deg2rad(b.latitude - a.latitude);
    final dLng = _deg2rad(b.longitude - a.longitude);
    final aa =
        (Math.sin(dLat / 2) * Math.sin(dLat / 2)) +
        (Math.cos(_deg2rad(a.latitude)) *
            Math.cos(_deg2rad(b.latitude)) *
            Math.sin(dLng / 2) *
            Math.sin(dLng / 2));
    final c = 2 * Math.atan2(Math.sqrt(aa), Math.sqrt(1 - aa));
    return R * c;
  }

  double _deg2rad(double deg) => deg * (3.141592653589793 / 180.0);

  @override
  void initState() {
    super.initState();
    context.read<GetAllProvidersCubit>().getAllProviders(
      serviceCategoryId: widget.categoryId,
    );
  }

  @override
  void didUpdateWidget(covariant GoogleMapScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.categoryId != widget.categoryId) {
      _selectedId = null;
      _selectedDistanceKmText = null; // نصفر المسافة
      context.read<GetAllProvidersCubit>().getAllProviders(
        serviceCategoryId: widget.categoryId,
      );
    }
  }

  // ================= ماركرز بصورة البروفايدر ================
  Future<void> _rebuildMarkers(List<ProviderData> providers) async {
    final theme = Theme.of(context);
    final set = <Marker>{};

    for (final p in providers) {
      final up = p.userProfileDto;
      final lat = up?.lat;
      final lng = up?.lng;
      if (lat == null || lng == null) continue;

      final id = p.id ?? '${up?.fullName}@$lat,$lng';
      final selected = id == _selectedId;

      final icon = await _markerIconFromImage(
        imageUrl: _fullImageUrl(up?.avatarUrl),
        diameter: selected ? 140 : 110,
        borderColor: selected ? theme.colorScheme.primary : Colors.white,
        borderWidth: selected ? 6 : 4,
      );

      set.add(
        Marker(
          markerId: MarkerId(id),
          position: LatLng(lat, lng),
          icon: icon,
          infoWindow: InfoWindow(
            title: up?.fullName,
            snippet: p.businessAddress,
          ),
          onTap: () {
            setState(() {
              _selectedId = id;
              // ======= جديد: حساب المسافة نصياً =======
              final me = _getSavedUserLocation();
              if (me != null) {
                final km = _haversineKm(me, LatLng(lat, lng));
                _selectedDistanceKmText =
                    '${context.locale.translate('distance')!}: ${km.toStringAsFixed(km >= 10 ? 0 : 1)} ${context.locale.translate('km')!}';
              } else {
                _selectedDistanceKmText = null;
              }
            });

            _map?.animateCamera(
              CameraUpdate.newCameraPosition(
                CameraPosition(target: LatLng(lat, lng), zoom: 16),
              ),
            );

            final idx = providers.indexOf(p);
            if (idx >= 0) {
              _listCtrl.animateTo(
                (280.0 + 10.0) * idx,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut,
              );
            }
            _rebuildMarkers(providers);
          },
        ),
      );
    }

    if (!mounted) return;
    setState(() {
      _markers
        ..clear()
        ..addAll(set);
    });
  }

  // يصنع أيقونة ماركر من صورة نت (دائرة + بوردر اختياري)
  Future<BitmapDescriptor> _markerIconFromImage({
    required String? imageUrl,
    required double diameter,
    required Color borderColor,
    double borderWidth = 4,
  }) async {
    final key =
        '${imageUrl ?? "placeholder"}@$diameter@$borderColor@$borderWidth';
    final cached = _iconCache[key];
    if (cached != null) return cached;

    final bytes = await _drawCircularAvatarBytes(
      imageUrl: imageUrl,
      diameter: diameter,
      borderColor: borderColor,
      borderWidth: borderWidth,
    );
    final icon = BitmapDescriptor.fromBytes(bytes);
    _iconCache[key] = icon;
    return icon;
  }

  Future<Uint8List> _drawCircularAvatarBytes({
    required String? imageUrl,
    required double diameter,
    required Color borderColor,
    double borderWidth = 4,
  }) async {
    final rec = ui.PictureRecorder();
    final canvas = Canvas(rec);
    final size = ui.Size(diameter, diameter);
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2;

    final shadow = Paint()
      ..color = Colors.black.withOpacity(0.16)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    canvas.drawCircle(c.translate(0, 3), r - 2, shadow);

    final clip = Path()
      ..addOval(Rect.fromCircle(center: c, radius: r - borderWidth));
    canvas.save();
    canvas.clipPath(clip);

    ui.Image? img;
    try {
      if (imageUrl != null && imageUrl.isNotEmpty) {
        final data = (await NetworkAssetBundle(
          Uri.parse(imageUrl),
        ).load(imageUrl)).buffer.asUint8List();
        final codec = await ui.instantiateImageCodec(
          data,
          targetWidth: diameter.toInt(),
          targetHeight: diameter.toInt(),
        );
        final frame = await codec.getNextFrame();
        img = frame.image;
      }
    } catch (_) {}

    if (img != null) {
      final src = Rect.fromLTWH(
        0,
        0,
        img.width.toDouble(),
        img.height.toDouble(),
      );
      final dst = Rect.fromLTWH(0, 0, size.width, size.height);
      canvas.drawImageRect(img, src, dst, Paint());
    } else {
      canvas.drawRect(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Paint()..color = Colors.grey.shade300,
      );
      canvas.drawCircle(c, diameter * 0.18, Paint()..color = Colors.white);
    }

    canvas.restore();

    canvas.drawCircle(
      c,
      r - borderWidth / 2,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = borderWidth
        ..color = borderColor,
    );

    final pic = rec.endRecording();
    final imgFinal = await pic.toImage(size.width.toInt(), size.height.toInt());
    final bytes = await imgFinal.toByteData(format: ui.ImageByteFormat.png);
    return bytes!.buffer.asUint8List();
  }

  String? _fullImageUrl(String? path) {
    if (path == null || path.isEmpty) return null;
    if (path.startsWith('http')) return path;
    return '${Api.baseImageUrl}$path';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<GetAllProvidersCubit, GetAllProvidersState>(
        listener: (context, state) async {
          if (state is GetAllProvidersSuccessful) {
            final list = state.providers.data?.providerData ?? <ProviderData>[];
            await _rebuildMarkers(list);
          }
        },
        builder: (context, state) {
          final loading = state is GetAllProvidersLoading;
          final providers = (state is GetAllProvidersSuccessful)
              ? (state.providers.data?.providerData ?? <ProviderData>[])
              : <ProviderData>[];

          return Stack(
            children: [
              GoogleMap(
                initialCameraPosition: _initCam,
                onMapCreated: (c) => _map = c,
                markers: _markers,
                myLocationEnabled: true,
                myLocationButtonEnabled: false,
                zoomControlsEnabled: false,
                compassEnabled: true,
              ),

              // ===== نص المسافة البسيط =====
              if (_selectedDistanceKmText != null)
                Positioned(
                  top: 16,
                  left: 16,
                  right: 16,
                  child: SafeArea(
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.07),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Text(
                          _selectedDistanceKmText!,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ),
                ),

              // زر الرجوع (حافظناه)
              Positioned(
                top: 20,
                left: 12,
                right: 12,
                child: SafeArea(
                  child: Align(
                    alignment: context.locale.isEnLocale
                        ? Alignment.centerLeft
                        : Alignment.centerRight,
                    child: Material(
                      color: Colors.white,
                      elevation: 2,
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () => Navigator.of(context).maybePop(),
                        child: const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Icon(Icons.arrow_back, size: 22),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 20,
                left: 12,
                right: 12,
                child: SafeArea(
                  child: Align(
                    alignment: context.locale.isEnLocale
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Material(
                      color: Colors.white,
                      elevation: 2,
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () async {
                          bool serviceEnabled =
                              await Geolocator.isLocationServiceEnabled();
                          if (!serviceEnabled) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  context.locale.translate(
                                        "location_services_disabled",
                                      ) ??
                                      "Location services are disabled",
                                ),
                              ),
                            );
                            return;
                          }

                          LocationPermission permission =
                              await Geolocator.checkPermission();
                          if (permission == LocationPermission.denied) {
                            permission = await Geolocator.requestPermission();
                            if (permission == LocationPermission.denied) return;
                          }
                          if (permission == LocationPermission.deniedForever) {
                            return;
                          }

                          final pos = await Geolocator.getCurrentPosition(
                            desiredAccuracy: LocationAccuracy.high,
                          );

                          final latLng = LatLng(pos.latitude, pos.longitude);
                          await _map?.animateCamera(
                            CameraUpdate.newCameraPosition(
                              CameraPosition(target: latLng, zoom: 16),
                            ),
                          );
                        },
                        child: const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Icon(Icons.my_location_rounded, size: 22),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // ===== الكروت + الأزرار (كما كانت) =====
              if (providers.isNotEmpty)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 12,
                  child: SafeArea(
                    top: false,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            height: 180,
                            child: ListView.separated(
                              controller: _listCtrl,
                              scrollDirection: Axis.horizontal,
                              padding: EdgeInsets.zero,
                              itemCount: providers.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(width: 10),
                              itemBuilder: (context, i) {
                                final p = providers[i];
                                final up = p.userProfileDto;
                                final id = p.id ?? '$i';
                                final selected = id == _selectedId;

                                return GestureDetector(
                                  onTap: () async {
                                    setState(() {
                                      _selectedId = id;

                                      // ======= جديد: حساب المسافة عند اختيار الكارت =======
                                      final me = _getSavedUserLocation();
                                      final lat = up?.lat;
                                      final lng = up?.lng;
                                      if (me != null &&
                                          lat != null &&
                                          lng != null) {
                                        final km = _haversineKm(
                                          me,
                                          LatLng(lat, lng),
                                        );
                                        _selectedDistanceKmText =
                                            '${context.locale.translate('distance')!}: ${km.toStringAsFixed(km >= 10 ? 0 : 1)} ${context.locale.translate('km')!}';
                                      } else {
                                        _selectedDistanceKmText = null;
                                      }
                                    });

                                    final lat = up?.lat;
                                    final lng = up?.lng;
                                    if (lat != null && lng != null) {
                                      await _map?.animateCamera(
                                        CameraUpdate.newCameraPosition(
                                          CameraPosition(
                                            target: LatLng(lat, lng),
                                            zoom: 16,
                                          ),
                                        ),
                                      );
                                    }
                                    await _rebuildMarkers(providers);
                                  },
                                  child: Container(
                                    width: 280,
                                    padding: const EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(18),
                                      border: Border.all(
                                        color: selected
                                            ? kPrimaryColor
                                            : Colors.transparent,
                                        width: 2,
                                      ),
                                    ),
                                    child: ProviderCard(
                                      role: p.businessNames ?? [],

                                      name:
                                          up?.fullName ??
                                          context.locale.translate(
                                            "provider",
                                          ) ??
                                          'مزود خدمة',
                                      imageUrl:
                                          _fullImageUrl(up?.avatarUrl) ?? '',
                                      addressLine1: p.businessAddress ?? '',
                                      onViewProfile: () {
                                        Navigator.pushNamed(
                                          context,
                                          kProviderProfileRoute,
                                          arguments: p,
                                        );
                                      },
                                      isFavorite: false,
                                      onFavoriteChanged: (_) {},
                                      ratingWidget: ReadonlyRating(
                                        rating: (p.averageRating ?? 0)
                                            .toDouble(),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: CustomButton(
                                  onPressed: () {
                                    _selectedId == null
                                        ? ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              duration: const Duration(
                                                seconds: 2,
                                              ),
                                              content: Text(
                                                context.locale.translate(
                                                      'select_provider_first',
                                                    ) ??
                                                    "حدد مزود الخدمة اولا",
                                              ),
                                            ),
                                          )
                                        : Navigator.pushNamed(
                                            context,
                                            kCreateServiceRoute,
                                            arguments: providers
                                                .where(
                                                  (p) => p.id == _selectedId,
                                                )
                                                .first,
                                          );
                                  },
                                  btnText: context.locale.translate(
                                    'continue',
                                  )!,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: CustomButton(
                                  color: Colors.white,
                                  txtColor: Color(0xff666666),

                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (ctx) => AlertDialog(
                                        backgroundColor: Colors.white,
                                        title: Text(
                                          context.locale.translate(
                                            'provider_not_selected_title',
                                          )!,
                                        ),
                                        content: Text(
                                          context.locale.translate(
                                            'provider_not_selected_message',
                                          )!,
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.of(ctx).pop(),
                                            child: Text(
                                              context.locale.translate('back')!,
                                              style: const TextStyle(
                                                color: kPrimaryColor,
                                              ),
                                            ),
                                          ),
                                          TextButton(
                                            onPressed: () {
                                              Navigator.of(ctx).pop();
                                              Navigator.pushNamed(
                                                context,
                                                kCreateServiceRoute,
                                                arguments: providers
                                                    .where(
                                                      (p) =>
                                                          p.id == _selectedId,
                                                    )
                                                    .first,
                                              );
                                            },
                                            child: Text(
                                              context.locale.translate(
                                                'proceed',
                                              )!,
                                              style: const TextStyle(
                                                color: Colors.red,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                  btnText: context.locale.translate('skip')!,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

              if (loading)
                const Align(
                  alignment: Alignment.topCenter,
                  child: LinearProgressIndicator(minHeight: 3),
                ),
            ],
          );
        },
      ),
    );
  }
}
