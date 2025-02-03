
part of 'fasting_ledger_tab_change_bloc.dart';
@immutable
abstract class FastingLedgerTabChangeEvent {}

class TabChangeEvent extends FastingLedgerTabChangeEvent {
  final int tabIndex;
  TabChangeEvent({required this.tabIndex});
}
