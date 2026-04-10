import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'empty.g.dart';

@riverpod
String emptyConfig(Ref ref) {
  return '';
}
