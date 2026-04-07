import 'package:flutter/material.dart';
import 'package:gahez_egypt/core/utils/helper.dart';

class ServiceItem {
  final String id; // معرّف الخدمة/الفئة (مثلاً: cleaning)
  final String name; // اسم الخدمة (مثلاً: تنظيف المنازل)
  final String categoryId; // فئة التجميع (مثلاً: cleaning)
  ServiceItem({required this.id, required this.name, required this.categoryId});
}

/// بيانات مبدئية للتجربة – استبدلها ببياناتك أو API لاحقًا
/// Note: هذه البيانات يجب أن تأتي من API في الإنتاج
/// الترجمات موجودة في ملفات JSON ولكن هذه القائمة تستخدم للبحث فقط
final List<ServiceItem> kServiceIndex = [
  ServiceItem(
    id: 'cleaning_home',
    name: 'cleaning_home', // سيتم ترجمتها في UI
    categoryId: 'cleaning',
  ),
  ServiceItem(
    id: 'cleaning_office',
    name: 'cleaning_office', // سيتم ترجمتها في UI
    categoryId: 'cleaning',
  ),
  ServiceItem(
    id: 'sterilization',
    name: 'sterilization',
    categoryId: 'cleaning',
  ),
  ServiceItem(id: 'carpet_wash', name: 'carpet_wash', categoryId: 'cleaning'),
  ServiceItem(id: 'plumbing', name: 'plumbing', categoryId: 'plumbing'),
  ServiceItem(id: 'electric', name: 'electric', categoryId: 'electric'),
  ServiceItem(id: 'painting', name: 'painting', categoryId: 'painting'),
];

class ServiceSearchField extends StatefulWidget {
  /// ماذا يحدث عند اختيار خدمة (مثلاً نروح لصفحة الفئة)
  final void Function(ServiceItem item) onPick;

  const ServiceSearchField({super.key, required this.onPick});

  @override
  State<ServiceSearchField> createState() => _ServiceSearchFieldState();
}

class _ServiceSearchFieldState extends State<ServiceSearchField> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  // Note: _debounceMs was removed as debouncing is currently disabled
  // static const _debounceMs = 250; // Uncomment if debouncing is re-enabled

  // Timer? _debounce;
  List<ServiceItem> _results = [];
  bool _showResults = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onChanged);
    _focusNode.addListener(() {
      setState(() => _showResults = _focusNode.hasFocus && _results.isNotEmpty);
    });
  }

  @override
  void dispose() {
    // _debounce?.cancel();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onChanged() {
    // _debounce?.cancel();
    // _debounce = Timer(Duration(milliseconds: _debounceMs), _runSearch);
    _runSearch();
  }

  void _runSearch() {
    final q = _controller.text.trim();
    if (q.length < 2) {
      setState(() {
        _results = [];
        _showResults = _focusNode.hasFocus && _results.isNotEmpty;
      });
      return;
    }

    final lower = q.toLowerCase();
    // البحث في الأسماء - نبحث في المفاتيح (service_xxx) مباشرة
    // في الإنتاج يجب البحث في الأسماء المترجمة من API
    final matches = kServiceIndex.where((s) {
      final n = s.name.toLowerCase();
      return n.contains(lower);
    }).toList();

    setState(() {
      _results = matches;
      _showResults = _focusNode.hasFocus && _results.isNotEmpty;
    });
  }

  String _getTranslatedServiceNameForDisplay(BuildContext context, String key) {
    final translationKey = "service_$key";
    return context.locale.translate(translationKey) ?? key;
  }

  void _submit(String q) {
    // لو كتب “تنظيف” مثلاً وما اختارش عنصر، نختار أول نتيجة
    if (_results.isNotEmpty) {
      widget.onPick(_results.first);
      _closeResults();
    }
  }

  void _closeResults() {
    setState(() => _showResults = false);
    _focusNode.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // مربع البحث
          TextField(
            controller: _controller,
            focusNode: _focusNode,
            textInputAction: TextInputAction.search,
            onSubmitted: _submit,
            decoration: InputDecoration(
              hintText:
                  context.locale.translate("search_service_hint") ??
                  'ابحث باسم الخدمة: تنظيف، تعقيم، سباكة…',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: const Color(0xFFF6F9FF),
              contentPadding: const EdgeInsets.symmetric(vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          // قائمة النتائج (تظهر فقط عند وجود نتائج والتركيز داخل الحقل)
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 150),
            child: _showResults
                ? Container(
                    key: const ValueKey('results'),
                    margin: const EdgeInsets.only(top: 8),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(.06),
                          blurRadius: 10,
                          offset: const Offset(0, 6),
                        ),
                      ],
                      border: Border.all(color: const Color(0xFFE9EEF7)),
                    ),
                    constraints: const BoxConstraints(maxHeight: 280),
                    child: _results.isEmpty
                        ? const SizedBox.shrink()
                        : ListView.separated(
                            shrinkWrap: true,
                            itemCount: _results.length,
                            separatorBuilder: (_, __) =>
                                const Divider(height: 1),
                            itemBuilder: (context, i) {
                              final item = _results[i];
                              final translatedName =
                                  _getTranslatedServiceNameForDisplay(
                                    context,
                                    item.name,
                                  );
                              return ListTile(
                                title: _highlight(
                                  translatedName,
                                  _controller.text,
                                ),
                                leading: const Icon(
                                  Icons.miscellaneous_services_outlined,
                                ),
                                trailing: _CategoryChip(item.categoryId),
                                onTap: () {
                                  widget.onPick(item);
                                  _closeResults();
                                },
                              );
                            },
                          ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  /// إبراز الجزء المتوافق مع نص البحث
  Widget _highlight(String text, String query) {
    if (query.isEmpty) {
      return Text(text, maxLines: 1, overflow: TextOverflow.ellipsis);
    }
    final q = query.toLowerCase();
    final t = text;
    final lower = t.toLowerCase();

    final start = lower.indexOf(q);
    if (start == -1) {
      return Text(t, maxLines: 1, overflow: TextOverflow.ellipsis);
    }

    final end = start + q.length;
    final before = t.substring(0, start);
    final match = t.substring(start, end);
    final after = t.substring(end);

    return RichText(
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        style: DefaultTextStyle.of(context).style,
        children: [
          TextSpan(text: before),
          TextSpan(
            text: match,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          TextSpan(text: after),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String id;
  const _CategoryChip(this.id);

  String _label(BuildContext context) {
    switch (id) {
      case 'cleaning':
        return context.locale.translate("category_cleaning") ?? 'نظافة';
      case 'plumbing':
        return context.locale.translate("category_plumbing") ?? 'سباكة';
      case 'electric':
        return context.locale.translate("category_electric") ?? 'كهرباء';
      case 'painting':
        return context.locale.translate("category_painting") ?? 'دهان';
      default:
        return context.locale.translate("category_services") ?? 'خدمات';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(_label(context), style: const TextStyle(fontSize: 12)),
      backgroundColor: const Color(0xFFE8F1FF),
      side: BorderSide.none,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    );
  }
}
