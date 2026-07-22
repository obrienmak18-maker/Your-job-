import 'package:flutter_riverpod/flutter_riverpod.dart';

/// State for push notifications.
class NotificationState {
  const NotificationState({
    this.permissionStatus = 'denied',
    this.isLoading = false,
    this.notifications = const [],
  });

  final String permissionStatus;
  final bool isLoading;
  final List<Map<String, dynamic>> notifications;

  NotificationState copyWith({
    String? permissionStatus,
    bool? isLoading,
    List<Map<String, dynamic>>? notifications,
  }) {
    return NotificationState(
      permissionStatus: permissionStatus ?? this.permissionStatus,
      isLoading: isLoading ?? this.isLoading,
      notifications: notifications ?? this.notifications,
    );
  }
}

/// Notifier managing push notifications.
class NotificationNotifier extends StateNotifier<NotificationState> {
  NotificationNotifier() : super(const NotificationState()) {
    _initialize();
  }

  Future<void> _initialize() async {
    state = state.copyWith(isLoading: true);
    // Permission request will be integrated with firebase_messaging
    state = state.copyWith(isLoading: false);
  }

  Future<void> requestPermission() async {
    state = state.copyWith(isLoading: true);
    // Placeholder for FCM permission request
    state = state.copyWith(permissionStatus: 'authorized', isLoading: false);
  }

  void clearNotifications() {
    state = state.copyWith(notifications: []);
  }
}

final notificationProvider = StateNotifierProvider<NotificationNotifier, NotificationState>(
  (ref) => NotificationNotifier(),
);

/// Sample notifications for demo.
class NotificationSampleData {
  static final List<Map<String, dynamic>> samples = [
    {
      'title': 'Nouvelle mission disponible',
      'body': 'Termine ta leçon quotidienne pour gagner +25 XP',
      'timestamp': DateTime.now().subtract(const Duration(minutes: 5)),
    },
    {
      'title': 'Badge débloqué',
      'body': 'Tu as obtenu le badge "Première semaine" !',
      'timestamp': DateTime.now().subtract(const Duration(hours: 2)),
    },
    {
      'title': 'Rappel',
      'body': 'N\'oublie pas de continuer ton parcours aujourd\'hui',
      'timestamp': DateTime.now().subtract(const Duration(days: 1)),
    },
  ];
}