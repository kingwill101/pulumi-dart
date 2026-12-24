import 'package:pulumi/pulumi.dart' as pulumi;

enum NetworkAttachmentConnectionPreference(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  acceptAutomatic("ACCEPT_AUTOMATIC"),
  acceptManual("ACCEPT_MANUAL"),
  invalid("INVALID");

  static NetworkAttachmentConnectionPreference fromValue(String value) =>
      switch (value) {
        "ACCEPT_AUTOMATIC" => .acceptAutomatic,
        "ACCEPT_MANUAL" => .acceptManual,
        "INVALID" => .invalid,
        _ => throw ArgumentError(
          'Unknown NetworkAttachmentConnectionPreference value: $value',
        ),
      };
}
