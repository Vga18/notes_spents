import 'package:mobx/mobx.dart';
import 'package:notes_spents/model/spents.dart';
import 'package:notes_spents/repository/spents_repository.dart';

part 'spents_view_model.g.dart';

class SpentsViewModel = _SpentsViewModelBase with _$SpentsViewModel;

abstract class _SpentsViewModelBase with Store {
  final SpentsRepository _spentsRepository;
  final String userId;
  _SpentsViewModelBase(this._spentsRepository, this.userId);

  @observable
  ObservableList<SpentsModel> spent = ObservableList<SpentsModel>();

  @observable
  bool isLoading = false;

  @action
  Future<void> loadSpent() async{
    isLoading = true;
    try{
      final result = await _spentsRepository.fetchspent();
      spent.clear();
      spent.addAll(result);
    }catch(_){}
    isLoading = false;
  }

  @action
  Future<void> addspent(String title, double? volume,double amount) async{
    final newspent = SpentsModel(userId: userId, volume: volume,title: title, amount: amount);
    try{
      await _spentsRepository.createspent(newspent);
      await loadSpent();
    }catch(_){}
    isLoading = false;
  }

  @action
  Future<void>editspent(SpentsModel spent) async{
    final editspent = SpentsModel(id: spent.id, userId: userId, title: spent.title, volume: spent.volume, amount: spent.amount);
    isLoading = true;
    try{
      await _spentsRepository.updatespent(editspent);
      await loadSpent();
    }catch(_){}
    isLoading = false;
  }

  @action
  Future<void> removespent(String id) async{
    isLoading = true;
    try{
      await _spentsRepository.deletespent(id);
      spent.removeWhere((spent) => spent.id == id);
    }catch(_){}
    isLoading = false;
  }

}