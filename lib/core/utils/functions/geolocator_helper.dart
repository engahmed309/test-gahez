import 'package:geolocator/geolocator.dart';

/// الحالة النهائية اللي نرجعها لك علشان تتصرف (جاهز/مرفوض/الخدمة مقفولة..)
enum LocationGateState {
  ready, // GPS شغال + إذن الموقع مسموح
  serviceDisabled, // GPS/Location Service مقفول
  denied, // الإذن مرفوض حالياً (مش forever)
  deniedForever, // الإذن مرفوض دائماً (لازم تفتح إعدادات التطبيق)
}

/// تفاصيل نتيجة الفحص
class LocationGateResult {
  final LocationGateState state;
  final bool serviceEnabled;
  final LocationPermission permission;

  const LocationGateResult({
    required this.state,
    required this.serviceEnabled,
    required this.permission,
  });

  bool get isReady => state == LocationGateState.ready;
}

/// هل خدمة الموقع (GPS) مفعّلة على الجهاز؟
Future<bool> isGpsEnabled() async {
  return Geolocator.isLocationServiceEnabled();
}

/// إرجاع حالة صلاحية الموقع الحالية بدون طلب
Future<LocationPermission> checkLocationPermission() async {
  return Geolocator.checkPermission();
}

/// طلب إذن الموقع (لو حابب تطلبه صراحة)
Future<LocationPermission> requestLocationPermission() async {
  return Geolocator.requestPermission();
}

/// فحص شامل: نتحقق من الخدمة + الصلاحية.
/// [requestIfNeeded] = true هيطلب الإذن لو كان Denied (المرة الأولى).
Future<LocationGateResult> ensureLocationGate({
  bool requestIfNeeded = true,
}) async {
  // 1) هل الـ GPS/الخدمة شغّالة؟
  final serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    return LocationGateResult(
      state: LocationGateState.serviceDisabled,
      serviceEnabled: false,
      permission: await Geolocator.checkPermission(),
    );
  }

  // 2) صلاحيات الموقع
  LocationPermission perm = await Geolocator.checkPermission();

  if (perm == LocationPermission.denied && requestIfNeeded) {
    perm = await Geolocator.requestPermission();
  }

  if (perm == LocationPermission.denied) {
    return LocationGateResult(
      state: LocationGateState.denied,
      serviceEnabled: true,
      permission: perm,
    );
  }

  if (perm == LocationPermission.deniedForever) {
    return LocationGateResult(
      state: LocationGateState.deniedForever,
      serviceEnabled: true,
      permission: perm,
    );
  }

  // (optional) iOS قد ترجع restricted
  if (perm == LocationPermission.unableToDetermine) {
    return LocationGateResult(
      state: LocationGateState.denied,
      serviceEnabled: serviceEnabled,
      permission: perm,
    );
  }

  // 3) جاهزين
  return LocationGateResult(
    state: LocationGateState.ready,
    serviceEnabled: true,
    permission: perm,
  );
}

/// ستريم يفيدك لو حابب تتابع تغيّر حالة خدمة الموقع أثناء بقاء المستخدم على الشاشة
Stream<ServiceStatus> locationServiceStatusStream() {
  return Geolocator.getServiceStatusStream();
}
