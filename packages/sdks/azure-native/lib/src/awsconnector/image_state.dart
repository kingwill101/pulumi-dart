import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ImageState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  available("available"),
  deregistered("deregistered"),
  disabled("disabled"),
  error("error"),
  failed("failed"),
  invalid("invalid"),
  pending("pending"),
  transient("transient");

  static ImageState fromValue(String value) => switch (value) {
    "available" => .available,
    "deregistered" => .deregistered,
    "disabled" => .disabled,
    "error" => .error,
    "failed" => .failed,
    "invalid" => .invalid,
    "pending" => .pending,
    "transient" => .transient,
    _ => throw ArgumentError('Unknown ImageState value: $value'),
  };
}
