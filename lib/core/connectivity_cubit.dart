import 'package:bloc/bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

enum NetStatus { online, offline, unknown }

class ConnectivityCubit extends Cubit<NetStatus> {
  final Connectivity _connectivity;
  ConnectivityCubit(this._connectivity) : super(NetStatus.unknown) {
    _connectivity.onConnectivityChanged.listen((res) {
      final hasNet = res != ConnectivityResult.none;
      emit(hasNet ? NetStatus.online : NetStatus.offline);
    });
    _init();
  }

  Future<void> _init() async {
    try {
      final res = await _connectivity.checkConnectivity();
      final hasNet = res != ConnectivityResult.none;
      print("hasnet:$hasNet");
      emit(hasNet ? NetStatus.online : NetStatus.offline);
    } catch (e) {
      print("error in network check: $e");
      emit(NetStatus.unknown);
    }
  }
}
