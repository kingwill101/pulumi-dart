import 'package:pulumi/pulumi.dart' as pulumi;

/// Certificate Status.
enum CertificateStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCompleted("Completed"),
  valueFailed("Failed"),
  valueInProgress("InProgress");

  static CertificateStatus fromValue(String value) => switch (value) {
    "Completed" => .valueCompleted,
    "Failed" => .valueFailed,
    "InProgress" => .valueInProgress,
    _ => throw ArgumentError('Unknown CertificateStatus value: $value'),
  };
}
