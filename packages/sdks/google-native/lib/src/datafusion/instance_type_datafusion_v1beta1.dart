import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Instance type.
enum InstanceTypeDatafusionV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  basic("BASIC"),
  enterprise("ENTERPRISE"),
  developer("DEVELOPER");

  static InstanceTypeDatafusionV1beta1 fromValue(String value) =>
      switch (value) {
        "TYPE_UNSPECIFIED" => .typeUnspecified,
        "BASIC" => .basic,
        "ENTERPRISE" => .enterprise,
        "DEVELOPER" => .developer,
        _ => throw ArgumentError(
          'Unknown InstanceTypeDatafusionV1beta1 value: $value',
        ),
      };
}
