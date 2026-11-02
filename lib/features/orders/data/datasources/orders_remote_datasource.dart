import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/order_model.dart';
import '../../../../core/enums/user_role_enums.dart';

abstract class OrdersRemoteDataSource {
  Future<List<OrderModel>> getOrders(String userId, UserRole role);
  Future<OrderModel> createOrder(OrderModel order);
  Future<OrderModel> updateOrderStatus(
    String orderId,
    String status, {
    double? quotedPrice,
    double? finalPrice,
    String? craftsmanNotes,
    DateTime? completionDate,
  });
}

class OrdersRemoteDataSourceImpl implements OrdersRemoteDataSource {
  final SupabaseClient supabaseClient;

  OrdersRemoteDataSourceImpl(this.supabaseClient);

  @override
  Future<List<OrderModel>> getOrders(String userId, UserRole role) async {
    try {
      final isCraftsman = role == UserRole.craftsman;
      dynamic query = supabaseClient
          .from('orders')
          .select(
            isCraftsman
                ? '''
                  id,
                  customer_id,
                  craftsman_id,
                  title,
                  description,
                  status,
                  quoted_price,
                  final_price,
                  scheduled_date,
                  created_at,
                  updated_at,
                  completion_date,
                  customer_notes,
                  craftsman_notes,
                  service_type,
                  customer:profiles!customer_id(
                    id,
                    full_name,
                    avatar_url,
                    phone,
                    whatsapp
                  )
                '''
                : '''
                  id,
                  customer_id,
                  craftsman_id,
                  title,
                  description,
                  status,
                  quoted_price,
                  final_price,
                  scheduled_date,
                  created_at,
                  updated_at,
                  completion_date,
                  customer_notes,
                  craftsman_notes,
                  service_type,
                  craftsman:craftsman_profiles!craftsman_id(
                    id,
                    verification_status,
                    avg_rating,
                    total_reviews,
                    years_exp,
                    profiles(
                      full_name,
                      avatar_url,
                      phone
                    ),
                    crafts(name)
                  )
                ''',
          );

      if (isCraftsman) {
        // The caller must pass craftsman_profiles.id for craftsman users.
        query = query.eq('craftsman_id', userId);
      } else {
        query = query.eq('customer_id', userId);
      }
      final response = await query.order('created_at', ascending: false);

      return (response as List)
          .map((e) => OrderModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<OrderModel> createOrder(OrderModel order) async {
    try {
      final response = await supabaseClient
          .from('orders')
          .insert(order.toJson())
          .select('*, customer:customer_id(*), craftsman:craftsman_id(*)')
          .single();

      return OrderModel.fromJson(response);
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<OrderModel> updateOrderStatus(
    String orderId,
    String status, {
    double? quotedPrice,
    double? finalPrice,
    String? craftsmanNotes,
    DateTime? completionDate,
  }) async {
    try {
      final updateData = <String, dynamic>{'status': status};
      if (quotedPrice != null) updateData['quoted_price'] = quotedPrice;
      if (finalPrice != null) updateData['final_price'] = finalPrice;
      if (craftsmanNotes != null) {
        updateData['craftsman_notes'] = craftsmanNotes;
      }
      if (completionDate != null) {
        updateData['completion_date'] = completionDate.toIso8601String();
      }

      final response = await supabaseClient
          .from('orders')
          .update(updateData)
          .eq('id', orderId)
          .select(
            '''
              id,
              customer_id,
              craftsman_id,
              title,
              description,
              status,
              quoted_price,
              final_price,
              scheduled_date,
              created_at,
              updated_at,
              completion_date,
              customer_notes,
              craftsman_notes,
              service_type,
              customer:profiles!customer_id(id, full_name, avatar_url, phone, whatsapp),
              craftsman:craftsman_profiles!craftsman_id(
                id,
                verification_status,
                avg_rating,
                total_reviews,
                years_exp,
                profiles(full_name, avatar_url, phone),
                crafts(name)
              )
            ''',
          )
          .single();

      return OrderModel.fromJson(response);
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
