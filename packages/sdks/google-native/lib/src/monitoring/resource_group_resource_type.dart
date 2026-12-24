import 'package:pulumi/pulumi.dart' as pulumi;

/// The resource type of the group members.
enum ResourceGroupResourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  resourceTypeUnspecified("RESOURCE_TYPE_UNSPECIFIED"),
  instance("INSTANCE"),
  awsElbLoadBalancer("AWS_ELB_LOAD_BALANCER");

  static ResourceGroupResourceType fromValue(String value) => switch (value) {
    "RESOURCE_TYPE_UNSPECIFIED" => .resourceTypeUnspecified,
    "INSTANCE" => .instance,
    "AWS_ELB_LOAD_BALANCER" => .awsElbLoadBalancer,
    _ => throw ArgumentError('Unknown ResourceGroupResourceType value: $value'),
  };
}
