import 'package:pulumi/pulumi.dart' as pulumi;

/// The deprecation state of this resource. This can be ACTIVE, DEPRECATED, OBSOLETE, or DELETED. Operations which communicate the end of life date for an image, can use ACTIVE. Operations which create a new resource using a DEPRECATED resource will return successfully, but with a warning indicating the deprecated resource and recommending its replacement. Operations which use OBSOLETE or DELETED resources will be rejected and result in an error.
enum DeprecationStatusStateComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  active("ACTIVE"),
  deleted("DELETED"),
  deprecated("DEPRECATED"),
  obsolete("OBSOLETE");

  static DeprecationStatusStateComputeV1 fromValue(String value) =>
      switch (value) {
        "ACTIVE" => .active,
        "DELETED" => .deleted,
        "DEPRECATED" => .deprecated,
        "OBSOLETE" => .obsolete,
        _ => throw ArgumentError(
          'Unknown DeprecationStatusStateComputeV1 value: $value',
        ),
      };
}
