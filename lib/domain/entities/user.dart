class User {
  final String name;
  final String email;
  final String avatarPath;
  final int orders;
  final int favorites;
  final int points;

  User({
    required this.name,
    required this.email,
    required this.avatarPath,
    required this.orders,
    required this.favorites,
    required this.points,
  });

  User copyWith({
    String? name,
    String? email,
    String? avatarPath,
    int? orders,
    int? favorites,
    int? points,
  }) {
    return User(
      name: name ?? this.name,
      email: email ?? this.email,
      avatarPath: avatarPath ?? this.avatarPath,
      orders: orders ?? this.orders,
      favorites: favorites ?? this.favorites,
      points: points ?? this.points,
    );
  }
}
