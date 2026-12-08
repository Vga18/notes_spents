// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spents_view_model.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$SpentsViewModel on _SpentsViewModelBase, Store {
  late final _$spentAtom = Atom(
    name: '_SpentsViewModelBase.spent',
    context: context,
  );

  @override
  ObservableList<SpentsModel> get spent {
    _$spentAtom.reportRead();
    return super.spent;
  }

  @override
  set spent(ObservableList<SpentsModel> value) {
    _$spentAtom.reportWrite(value, super.spent, () {
      super.spent = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: '_SpentsViewModelBase.isLoading',
    context: context,
  );

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$loadSpentAsyncAction = AsyncAction(
    '_SpentsViewModelBase.loadSpent',
    context: context,
  );

  @override
  Future<void> loadSpent() {
    return _$loadSpentAsyncAction.run(() => super.loadSpent());
  }

  late final _$addspentAsyncAction = AsyncAction(
    '_SpentsViewModelBase.addspent',
    context: context,
  );

  @override
  Future<void> addspent(String title, double? volume, double amount) {
    return _$addspentAsyncAction.run(
      () => super.addspent(title, volume, amount),
    );
  }

  late final _$editspentAsyncAction = AsyncAction(
    '_SpentsViewModelBase.editspent',
    context: context,
  );

  @override
  Future<void> editspent(SpentsModel spent) {
    return _$editspentAsyncAction.run(() => super.editspent(spent));
  }

  late final _$removespentAsyncAction = AsyncAction(
    '_SpentsViewModelBase.removespent',
    context: context,
  );

  @override
  Future<void> removespent(String id) {
    return _$removespentAsyncAction.run(() => super.removespent(id));
  }

  @override
  String toString() {
    return '''
spent: ${spent},
isLoading: ${isLoading}
    ''';
  }
}
