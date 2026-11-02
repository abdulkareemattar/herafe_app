// lib/utils/csa_calculator.dart

/// يحسب متوسط درجة رضا العملاء (CSAT) من قائمة من التقييمات.
/// التقييمات المتوقعة: قائمة من الأعداد الصحيحة (Integer) من 1 إلى 5.
/// 
/// المعادلة المستخدمة: المتوسط الحسابي للدرجات.
/// 
/// في أنظمة الـ CRM المتقدمة، قد تحتاج إلى صيغة مختلفة (مثل: (عدد الراضين / العدد الكلي) * 100).

/// /// 
/// @param scores قائمة بالدرجات التي حصل عليها العميل (مثلاً: [4, 5, 3, 5]).
/// @return متوسط الدرجات المحسوب، أو 0.0 إذا كانت القائمة فارغة.
double calculateCsat(List<int> scores) {
  if (scores == null || scores.isEmpty) {
    return 0.0;
  }

  // حساب المجموع الكلي للدرجات
  int totalScore = scores.fold(0, (previousValue, element) => previousValue + element);

  // حساب المتوسط (Average)
  double average = totalScore / scores.length;

  // يمكنك إضافة منطق التحويل إلى نسبة مئوية هنا إذا كان المطلوب هو النسبة المئوية
  // return average * 100.0;

  return average;
}
