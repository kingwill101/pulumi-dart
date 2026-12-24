import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum RecorderStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  failure("Failure"),
  pending("Pending"),
  success("Success");

  static RecorderStatus fromValue(String value) => switch (value) {
    "Failure" => .failure,
    "Pending" => .pending,
    "Success" => .success,
    _ => throw ArgumentError('Unknown RecorderStatus value: $value'),
  };
}
