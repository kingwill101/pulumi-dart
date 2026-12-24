import 'package:pulumi/pulumi.dart' as pulumi;

enum NetworkAttachmentConnectionPreferenceComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  acceptAutomatic("ACCEPT_AUTOMATIC"),
  acceptManual("ACCEPT_MANUAL"),
  invalid("INVALID");

  static NetworkAttachmentConnectionPreferenceComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "ACCEPT_AUTOMATIC" => .acceptAutomatic,
    "ACCEPT_MANUAL" => .acceptManual,
    "INVALID" => .invalid,
    _ => throw ArgumentError(
      'Unknown NetworkAttachmentConnectionPreferenceComputeBeta value: $value',
    ),
  };
}
