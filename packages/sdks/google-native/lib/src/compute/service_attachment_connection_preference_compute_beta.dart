import 'package:pulumi/pulumi.dart' as pulumi;

/// The connection preference of service attachment. The value can be set to ACCEPT_AUTOMATIC. An ACCEPT_AUTOMATIC service attachment is one that always accepts the connection from consumer forwarding rules.
enum ServiceAttachmentConnectionPreferenceComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  acceptAutomatic("ACCEPT_AUTOMATIC"),
  acceptManual("ACCEPT_MANUAL"),
  connectionPreferenceUnspecified("CONNECTION_PREFERENCE_UNSPECIFIED");

  static ServiceAttachmentConnectionPreferenceComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "ACCEPT_AUTOMATIC" => .acceptAutomatic,
    "ACCEPT_MANUAL" => .acceptManual,
    "CONNECTION_PREFERENCE_UNSPECIFIED" => .connectionPreferenceUnspecified,
    _ => throw ArgumentError(
      'Unknown ServiceAttachmentConnectionPreferenceComputeBeta value: $value',
    ),
  };
}
