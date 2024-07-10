import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../constants/enums.dart';

class InternetCubit extends Cubit<InternetState> {
  static InternetCubit get(BuildContext context) => BlocProvider.of(context);

  final Connectivity connectivity;

  StreamSubscription<ConnectivityResult>? _streamSubscription;

  InternetCubit(this.connectivity) : super(InternetState.initial) {
    _streamSubscription =
        connectivity.onConnectivityChanged.listen(_onConnectivityChanged);
  }

  void _onConnectivityChanged(ConnectivityResult result) {
    if (result == ConnectivityResult.wifi ||
        result == ConnectivityResult.mobile) {
      emit(InternetState.connected);
    } else {
      emit(InternetState.disconnected);
    }
  }

  @override
  Future<void> close() {
    _streamSubscription?.cancel();
    return super.close();
  }
}
