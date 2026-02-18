import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projeto_app_hortifruit/data/datasource/user_mock.dart';
import 'package:projeto_app_hortifruit/domain/entities/user.dart';

class UserNotifier extends StateNotifier<User?> {
  UserNotifier() : super(null);
  void login() {
    state = userMock;
  }

  void logout() {
    state = null;
  }

  void updateProfile({String? name, String? email, String? avatarPath}) {
    if (state == null) return;
    state = state!.copyWith(name: name, email: email, avatarPath: avatarPath);
  }

  void addPoints(int value) {
    if (state == null) return;
    state = state!.copyWith(points: state!.points + value);
  }

  void addOrder() {
    if (state == null) return;
    state = state!.copyWith(orders: state!.orders + 1);
  }

  void updateFavorites(int value) {
    if (state == null) return;
    state = state!.copyWith(favorites: value);
  }
}

final userProvider = StateNotifierProvider<UserNotifier, User?>(
  (ref) => UserNotifier(),
);
