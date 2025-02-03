part of 'fasting_ledger_tab_change_bloc.dart';
@immutable
abstract class FastingLedgerTabChangeState{
  final int tabIndex;
  const FastingLedgerTabChangeState({required this.tabIndex});
}
class FastingLedgerTabChangeInitial extends FastingLedgerTabChangeState {
  const FastingLedgerTabChangeInitial({required super.tabIndex});
}
