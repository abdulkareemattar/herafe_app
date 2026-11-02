class Contact {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String phoneNumber;
  final String companyId; // يربط بـ Company
  final String title;
  final DateTime createdAt;

  Contact({ 
    required this.id, 
    required this.firstName, 
    required this.lastName, 
    required this.email, 
    required this.phoneNumber, 
    required this.companyId, 
    required this.title, 
    required this.createdAt,
  });

  // يمكن إضافة factory constructor هنا لتحويل JSON إلى كائن Contact
  factory Contact.fromJson(Map<String, dynamic> json) {
    return Contact(
      id: json['id'] as String? ?? '',
      firstName: json['first_name'] as String? ?? '',
      lastName: json['last_name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phoneNumber: json['phone_number'] as String? ?? '',
      companyId: json['company_id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      createdAt: (json['created_at'] as String).toDateTime(), // نحتاج لتحديد كيفية التعامل مع التاريخ
    );
  }

  // دالة تحويل الكائن إلى خريطة (Map) لإرساله إلى الـ API/قاعدة البيانات
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'phone_number': phoneNumber,
      'company_id': companyId,
      'title': title,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
