import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of an annotation.
enum AnnotationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  typeLegacyExportConsent("TYPE_LEGACY_EXPORT_CONSENT"),
  typeQwiklab("TYPE_QWIKLAB");

  static AnnotationType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "TYPE_LEGACY_EXPORT_CONSENT" => .typeLegacyExportConsent,
    "TYPE_QWIKLAB" => .typeQwiklab,
    _ => throw ArgumentError('Unknown AnnotationType value: $value'),
  };
}
