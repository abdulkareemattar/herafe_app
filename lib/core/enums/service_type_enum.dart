import 'package:freezed_annotation/freezed_annotation.dart';

enum ServiceType {
  @JsonValue('remote')
  remote('استشارة (عن بعد)'),

  @JsonValue('on_site')
  onSite('زيارة معاينة'),

  @JsonValue('direct_execution')
  directExecution('تنفيذ مباشر');

  final String label;
  const ServiceType(this.label);
}
