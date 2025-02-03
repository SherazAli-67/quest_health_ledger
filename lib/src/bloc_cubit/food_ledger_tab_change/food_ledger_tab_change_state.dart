part of 'food_ledger_tab_change_bloc.dart';
@immutable
abstract class FoodLedgerTabChangeState{
  final int tabIndex;
  const FoodLedgerTabChangeState({required this.tabIndex});
}
class FoodLedgerTabChangeInitial extends FoodLedgerTabChangeState {
  const FoodLedgerTabChangeInitial({required super.tabIndex});
}
