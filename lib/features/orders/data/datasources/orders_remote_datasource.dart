import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/order_model.dart';
import '../../../../core/enums/user_role_enums.dart';

abstract class OrdersRemoteDataSource {
  Future<List<OrderModel>> getOrders(String userId, UserRole role);
}

class OrdersRemoteDataSourceImpl implements OrdersRemoteDataSource {
  final SupabaseClient supabaseClient;

  OrdersRemoteDataSourceImpl(this.supabaseClient);

  @override
  Future<List<OrderModel>> getOrders(String userId, UserRole role) async {
    try {
      final roleColumn = role == UserRole.craftsman
          ? 'craftsman_id'
          : 'customer_id';

      final response = await supabaseClient
          .from('orders')
          .select('*, customer:customer_id(*), craftsman:craftsman_id(*)')
          .eq(roleColumn, userId)
          .order('created_at', ascending: false);

      return (response as List).map((e) => OrderModel.fromJson(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
