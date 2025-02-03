import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
part 'food_ledger_tab_change_event.dart';
part 'food_ledger_tab_change_state.dart';
class FoodLedgerTabChangeBloc extends Bloc<FoodLedgerTabChangeEvent, FoodLedgerTabChangeState> {
  FoodLedgerTabChangeBloc() : super(const FoodLedgerTabChangeInitial(tabIndex: 0)) {
    on<TabChangeEvent>((event, emit) {
      emit(FoodLedgerTabChangeInitial(tabIndex: event.tabIndex));
    });
  }
}