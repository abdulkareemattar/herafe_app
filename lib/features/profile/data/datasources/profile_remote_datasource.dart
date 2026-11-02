import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../craftsmen/data/models/craftsman_profile_model.dart';
import '../models/profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<ProfileModel> getProfile(String id);
  Future<ProfileModel> updateProfile(ProfileModel profile);
  Future<CraftsmanProfileModel> getCraftsmanProfile(String userId);
  Future<CraftsmanProfileModel> createCraftsmanProfile(
    CraftsmanProfileModel profile,
  );
  Future<CraftsmanProfileModel> updateCraftsmanProfile(
    CraftsmanProfileModel profile,
  );
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final SupabaseClient supabaseClient;

  ProfileRemoteDataSourceImpl({required this.supabaseClient});

  @override
  Future<ProfileModel> getProfile(String id) async {
    try {
      final response = await supabaseClient
          .from('profiles')
          .select()
          .eq('id', id)
          .single();
      return ProfileModel.fromJson(response);
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<ProfileModel> updateProfile(ProfileModel profile) async {
    try {
      final response = await supabaseClient
          .from('profiles')
          .update(profile.toJson())
          .eq('id', profile.id)
          .select()
          .single();
      return ProfileModel.fromJson(response);
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<CraftsmanProfileModel> getCraftsmanProfile(String userId) async {
    try {
      final response = await supabaseClient
          .from('craftsman_profiles')
          .select('*, profiles(city), crafts(name)')
          .eq('user_id', userId)
          .single();
      return CraftsmanProfileModel.fromJson(response);
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<CraftsmanProfileModel> createCraftsmanProfile(
    CraftsmanProfileModel profile,
  ) async {
    try {
      final response = await supabaseClient
          .from('craftsman_profiles')
          .insert(profile.toJson())
          .select()
          .single();
      return CraftsmanProfileModel.fromJson(response);
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<CraftsmanProfileModel> updateCraftsmanProfile(
    CraftsmanProfileModel profile,
  ) async {
    try {
      final response = await supabaseClient
          .from('craftsman_profiles')
          .update(profile.toJson())
          .eq('id', profile.id)
          .select()
          .single();
      return CraftsmanProfileModel.fromJson(response);
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
