import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

/// Connectivity status.
class ConnectivityState {
  const ConnectivityState({
    this.isOnline = true,
    this.connectionType = 'wifi',
  });

  final bool isOnline;
  final String connectionType;

  ConnectivityState copyWith({
    bool? isOnline,
    String? connectionType,
  }) {
    return ConnectivityState(
      isOnline: isOnline ?? this.isOnline,
      connectionType: connectionType ?? this.connectionType,
    );
  }
}

/// Provider for network connectivity.
class ConnectivityNotifier extends StateNotifier<ConnectivityState> {
  ConnectivityNotifier() : super(const ConnectivityState()) {
    _initialize();
  }

  StreamSubscription<List<ConnectivityResult>>? _subscription;

  void _initialize() {
    _checkConnectivity();
    _subscription = Connectivity().onConnectivityChanged.listen(_onConnectivityChanged);
  }

  Future<void> _checkConnectivity() async {
    final results = await Connectivity().checkConnectivity();
    _updateState(results);
  }

  void _onConnectivityChanged(List<ConnectivityResult> results) {
    _updateState(results);
  }

  void _updateState(List<ConnectivityResult> results) {
    final isOnline = results.any((r) => r != ConnectivityResult.none);
    String type = 'none';
    if (results.contains(ConnectivityResult.wifi)) {
      type = 'wifi';
    } else if (results.contains(ConnectivityResult.mobile)) {
      type = 'mobile';
    } else if (results.contains(ConnectivityResult.ethernet)) {
      type = 'ethernet';
    }
    state = state.copyWith(isOnline: isOnline, connectionType: type);
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}

final connectivityProvider = StateNotifierProvider<ConnectivityNotifier, ConnectivityState>(
  (ref) => ConnectivityNotifier(),
);