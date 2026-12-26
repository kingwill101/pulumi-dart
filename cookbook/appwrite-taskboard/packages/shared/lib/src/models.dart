/// Minimal user profile returned by Appwrite and by `GET /api/me`.
class UserProfile {
  const UserProfile({
    required this.id,
    required this.name,
    required this.email,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
    id: json['id'] as String,
    name: json['name'] as String? ?? '',
    email: json['email'] as String? ?? '',
  );

  final String id;
  final String name;
  final String email;

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'email': email};

  @override
  bool operator ==(Object other) =>
      other is UserProfile &&
      other.id == id &&
      other.name == name &&
      other.email == email;

  @override
  int get hashCode => Object.hash(id, name, email);

  @override
  String toString() => 'UserProfile(id: $id, name: $name, email: $email)';
}

/// A task row from the Appwrite `tasks` table.
class Task {
  const Task({
    required this.id,
    required this.title,
    required this.userId,
    this.completed = false,
  });

  factory Task.fromJson(Map<String, dynamic> json) => Task(
    id: json['\$id'] as String,
    title: json['title'] as String,
    completed: json['completed'] as bool? ?? false,
    userId: json['userId'] as String? ?? '',
  );

  final String id;
  final String title;
  final bool completed;

  /// Owner's Appwrite user ID (the table's `userId` column).
  final String userId;

  Map<String, dynamic> toJson() => {
    '\$id': id,
    'title': title,
    'completed': completed,
    'userId': userId,
  };

  Task copyWith({bool? completed}) => Task(
    id: id,
    title: title,
    userId: userId,
    completed: completed ?? this.completed,
  );

  @override
  bool operator ==(Object other) =>
      other is Task &&
      other.id == id &&
      other.title == title &&
      other.completed == completed &&
      other.userId == userId;

  @override
  int get hashCode => Object.hash(id, title, completed, userId);

  @override
  String toString() =>
      'Task(id: $id, title: $title, completed: $completed, userId: $userId)';
}
