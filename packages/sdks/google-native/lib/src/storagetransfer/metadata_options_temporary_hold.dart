import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how each object's temporary hold status should be preserved for transfers between Google Cloud Storage buckets. If unspecified, the default behavior is the same as TEMPORARY_HOLD_PRESERVE.
enum MetadataOptionsTemporaryHold(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  temporaryHoldUnspecified("TEMPORARY_HOLD_UNSPECIFIED"),
  temporaryHoldSkip("TEMPORARY_HOLD_SKIP"),
  temporaryHoldPreserve("TEMPORARY_HOLD_PRESERVE");

  static MetadataOptionsTemporaryHold fromValue(String value) =>
      switch (value) {
        "TEMPORARY_HOLD_UNSPECIFIED" => .temporaryHoldUnspecified,
        "TEMPORARY_HOLD_SKIP" => .temporaryHoldSkip,
        "TEMPORARY_HOLD_PRESERVE" => .temporaryHoldPreserve,
        _ => throw ArgumentError(
          'Unknown MetadataOptionsTemporaryHold value: $value',
        ),
      };
}
