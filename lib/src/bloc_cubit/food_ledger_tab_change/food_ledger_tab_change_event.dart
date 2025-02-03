
part of 'food_ledger_tab_change_bloc.dart';
@immutable
abstract class FoodLedgerTabChangeEvent {}

class TabChangeEvent extends FoodLedgerTabChangeEvent {
  final int tabIndex;
  TabChangeEvent({required this.tabIndex});
}
