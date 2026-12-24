import 'package:pulumi/pulumi.dart' as pulumi;

/// The desired stack type of the cluster. If a stack type is provided and does not match the current stack type of the cluster, update will attempt to change the stack type to the new type.
enum ClusterUpdateDesiredStackType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stackTypeUnspecified("STACK_TYPE_UNSPECIFIED"),
  ipv4("IPV4"),
  ipv4Ipv6("IPV4_IPV6");

  static ClusterUpdateDesiredStackType fromValue(String value) =>
      switch (value) {
        "STACK_TYPE_UNSPECIFIED" => .stackTypeUnspecified,
        "IPV4" => .ipv4,
        "IPV4_IPV6" => .ipv4Ipv6,
        _ => throw ArgumentError(
          'Unknown ClusterUpdateDesiredStackType value: $value',
        ),
      };
}
