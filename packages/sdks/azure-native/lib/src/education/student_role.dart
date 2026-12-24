import 'package:pulumi/pulumi.dart' as pulumi;

/// Student Role
enum StudentRole(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  student("Student"),
  admin("Admin");

  static StudentRole fromValue(String value) => switch (value) {
    "Student" => .student,
    "Admin" => .admin,
    _ => throw ArgumentError('Unknown StudentRole value: $value'),
  };
}
