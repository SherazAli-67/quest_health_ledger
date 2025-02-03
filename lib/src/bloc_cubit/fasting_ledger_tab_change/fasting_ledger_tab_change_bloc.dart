import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
part 'fasting_ledger_tab_change_event.dart';
part 'fasting_ledger_tab_change_state.dart';
class FastingLedgerTabChangeBloc extends Bloc<FastingLedgerTabChangeEvent, FastingLedgerTabChangeState> {
  FastingLedgerTabChangeBloc() : super(const FastingLedgerTabChangeInitial(tabIndex: 0)) {
    on<TabChangeEvent>((event, emit) {
      emit(FastingLedgerTabChangeInitial(tabIndex: event.tabIndex));
    });
  }
}