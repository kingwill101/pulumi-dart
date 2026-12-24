import 'package:pulumi/pulumi.dart' as pulumi;

enum ExtensionOptionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  doNotMergeExistingReadOnlyAndSecretProperties(
    "DoNotMergeExistingReadOnlyAndSecretProperties",
  ),
  includeInternalMetadata("IncludeInternalMetadata");

  static ExtensionOptionType fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "DoNotMergeExistingReadOnlyAndSecretProperties" =>
      .doNotMergeExistingReadOnlyAndSecretProperties,
    "IncludeInternalMetadata" => .includeInternalMetadata,
    _ => throw ArgumentError('Unknown ExtensionOptionType value: $value'),
  };
}
