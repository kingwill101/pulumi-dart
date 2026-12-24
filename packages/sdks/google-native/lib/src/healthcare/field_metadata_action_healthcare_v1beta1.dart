import 'package:pulumi/pulumi.dart' as pulumi;

/// Deidentify action for one field.
enum FieldMetadataActionHealthcareV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  actionUnspecified("ACTION_UNSPECIFIED"),
  transform("TRANSFORM"),
  inspectAndTransform("INSPECT_AND_TRANSFORM"),
  doNotTransform("DO_NOT_TRANSFORM");

  static FieldMetadataActionHealthcareV1beta1 fromValue(String value) =>
      switch (value) {
        "ACTION_UNSPECIFIED" => .actionUnspecified,
        "TRANSFORM" => .transform,
        "INSPECT_AND_TRANSFORM" => .inspectAndTransform,
        "DO_NOT_TRANSFORM" => .doNotTransform,
        _ => throw ArgumentError(
          'Unknown FieldMetadataActionHealthcareV1beta1 value: $value',
        ),
      };
}
