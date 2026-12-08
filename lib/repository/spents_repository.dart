import '../model/spents.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class SpentsRepository {
  Future<List<SpentsModel>> fetchspent();
  Future<void> createspent(SpentsModel spent);
  Future<void> updatespent(SpentsModel spent);
  Future<void> deletespent(String id);
}

class SpentsRepositoryImpl extends SpentsRepository{
  final _client = Supabase.instance.client;
  final String _tableName = 'spents';

  @override
  Future<List<SpentsModel>> fetchspent() async{
    // TODO: implement fetchspent
    final response = await _client.from(_tableName).select();
    return (response as List).map((json)=> SpentsModel.fromJson(json)).toList();
  }

  @override
  Future<void> createspent(SpentsModel spent) async{
    // TODO: implement createspent
    await _client.from(_tableName).insert(spent.toJson());
  }

  @override
  Future<void> deletespent(String id) async{
    // TODO: implement deletespent
    await _client.from(_tableName).delete().eq('id', id);
  }

  @override
  Future<void> updatespent(SpentsModel spent) async{
    // TODO: implement updatespent
    await _client.from(_tableName).update(spent.toJson()).eq('id', spent.id!);
  }
}