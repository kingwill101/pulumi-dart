import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Distinguishes between sentinel MIN/MAX versions and normal versions.
enum VersionKindContaineranalysisV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  versionKindUnspecified("VERSION_KIND_UNSPECIFIED"),
  normal("NORMAL"),
  minimum("MINIMUM"),
  maximum("MAXIMUM");

  static VersionKindContaineranalysisV1beta1 fromValue(String value) =>
      switch (value) {
        "VERSION_KIND_UNSPECIFIED" => .versionKindUnspecified,
        "NORMAL" => .normal,
        "MINIMUM" => .minimum,
        "MAXIMUM" => .maximum,
        _ => throw ArgumentError(
          'Unknown VersionKindContaineranalysisV1beta1 value: $value',
        ),
      };
}
