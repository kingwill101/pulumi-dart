import 'package:pulumi/pulumi.dart' as pulumi;

enum NetworkAttachmentConnectionPreferenceComputeV1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  acceptAutomatic("ACCEPT_AUTOMATIC"),
  acceptManual("ACCEPT_MANUAL"),
  invalid("INVALID");

  static NetworkAttachmentConnectionPreferenceComputeV1 fromValue(
    String value,
  ) => switch (value) {
    "ACCEPT_AUTOMATIC" => .acceptAutomatic,
    "ACCEPT_MANUAL" => .acceptManual,
    "INVALID" => .invalid,
    _ => throw ArgumentError(
      'Unknown NetworkAttachmentConnectionPreferenceComputeV1 value: $value',
    ),
  };
}
