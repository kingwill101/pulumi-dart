// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Lb resources.
class const LbState({
  /// ARN of the Lightsail load balancer.
  final pulumi.Input<String?>? arn,

  /// Timestamp when the load balancer was created.
  final pulumi.Input<String?>? createdAt,

  /// DNS name of the load balancer.
  final pulumi.Input<String?>? dnsName,

  /// Health check path of the load balancer. Default value `/`.
  final pulumi.Input<String?>? healthCheckPath,

  /// Instance port the load balancer will connect to.
  final pulumi.Input<int?>? instancePort,

  /// IP address type of the load balancer. Valid values: `dualstack`, `ipv4`. Default value `dualstack`.
  final pulumi.Input<String?>? ipAddressType,

  /// Name of the Lightsail load balancer.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Protocol of the load balancer.
  final pulumi.Input<String?>? protocol,

  /// Public ports of the load balancer.
  final pulumi.Input<List<int>?>? publicPorts,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Support code for the load balancer. Include this code in your email to support when you have questions about a load balancer in Lightsail. This code enables our support team to look up your Lightsail information more easily.
  final pulumi.Input<String?>? supportCode,

  /// Map of tags to assign to the resource. To create a key-only tag, use an empty string as the value. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdAt': ?createdAt,
      'dnsName': ?dnsName,
      'healthCheckPath': ?healthCheckPath,
      'instancePort': ?instancePort,
      'ipAddressType': ?ipAddressType,
      'name': ?name,
      'protocol': ?protocol,
      'publicPorts': ?publicPorts,
      'region': ?region,
      'supportCode': ?supportCode,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
      healthCheckPath: pulumi.decodeOptionalInput(
        map['healthCheckPath'],
        pulumi.decodeString,
      ),
      instancePort: pulumi.decodeOptionalInput(
        map['instancePort'],
        pulumi.decodeInt,
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      publicPorts: pulumi.decodeOptionalInput(
        map['publicPorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      supportCode: pulumi.decodeOptionalInput(
        map['supportCode'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
