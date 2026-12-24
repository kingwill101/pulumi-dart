import 'package:pulumi/pulumi.dart' as pulumi;

/// Distinguish between sentinel MIN/MAX versions and normal versions. If kind is not NORMAL, then the other fields are ignored.
enum VersionKindContaineranalysisV1alpha1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  normal("NORMAL"),
  minimum("MINIMUM"),
  maximum("MAXIMUM");

  static VersionKindContaineranalysisV1alpha1 fromValue(String value) =>
      switch (value) {
        "NORMAL" => .normal,
        "MINIMUM" => .minimum,
        "MAXIMUM" => .maximum,
        _ => throw ArgumentError(
          'Unknown VersionKindContaineranalysisV1alpha1 value: $value',
        ),
      };
}
