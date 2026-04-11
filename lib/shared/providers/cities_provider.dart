import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:harafi/core/network/supabase_client.dart';

part 'cities_provider.g.dart';

@Riverpod(keepAlive: true)
class Cities extends _$Cities {
  @override
  FutureOr<List<String>> build() async {
    final supabase = ref.watch(supabaseClientProvider);
    final response = await supabase.from('cities').select('name').order('name');
    final List<String> cities = (response as List)
        .map((e) => e['name'] as String)
        .toList();
    return cities;
  }
}
