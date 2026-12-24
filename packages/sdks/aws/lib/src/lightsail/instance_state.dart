// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_add_on.dart';

/// Input properties used for looking up and filtering Instance resources.
class const InstanceState({
  /// Add-on configuration for the instance. See below.
  final pulumi.Input<InstanceAddOn?>? addOn,

  /// ARN of the Lightsail instance (matches `id`).
  final pulumi.Input<String?>? arn,

  /// Availability Zone in which to create your instance. A list of available zones can be obtained using the AWS CLI command: [`aws lightsail get-regions --include-availability-zones`](https://awscli.amazonaws.com/v2/documentation/api/latest/reference/lightsail/get-regions.html).
  final pulumi.Input<String?>? availabilityZone,

  /// ID for a virtual private server image. A list of available blueprint IDs can be obtained using the AWS CLI command: [`aws lightsail get-blueprints`](https://awscli.amazonaws.com/v2/documentation/api/latest/reference/lightsail/get-blueprints.html).
  final pulumi.Input<String?>? blueprintId,

  /// Bundle of specification information. A list of available bundle IDs can be obtained using the AWS CLI command: [`aws lightsail get-bundles`](https://awscli.amazonaws.com/v2/documentation/api/latest/reference/lightsail/get-bundles.html).
  final pulumi.Input<String?>? bundleId,

  /// Number of vCPUs the instance has.
  final pulumi.Input<int?>? cpuCount,

  /// Timestamp when the instance was created.
  final pulumi.Input<String?>? createdAt,

  /// IP address type of the Lightsail Instance. Valid values: `dualstack`, `ipv4`, `ipv6`. Default: `dualstack`.
  final pulumi.Input<String?>? ipAddressType,

  /// List of IPv6 addresses for the Lightsail instance.
  final pulumi.Input<List<String>?>? ipv6Addresses,

  /// Whether this instance has a static IP assigned to it.
  final pulumi.Input<bool?>? isStaticIp,

  /// Name of your key pair. Created in the Lightsail console (cannot use `aws.ec2.KeyPair` at this time).
  final pulumi.Input<String?>? keyPairName,

  /// Name of the Lightsail Instance. Names must be unique within each AWS Region in your Lightsail account.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Private IP address of the instance.
  final pulumi.Input<String?>? privateIpAddress,

  /// Public IP address of the instance.
  final pulumi.Input<String?>? publicIpAddress,

  /// Amount of RAM in GB on the instance (e.g., 1.0).
  final pulumi.Input<double?>? ramSize,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. To create a key-only tag, use an empty string as the value. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Single lined launch script as a string to configure server with additional user data.
  final pulumi.Input<String?>? userData,

  /// User name for connecting to the instance (e.g., ec2-user).
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addOn':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceAddOn,
            Map<String, dynamic>
          >(addOn, (value) => value.toMap()),
      'arn': ?arn,
      'availabilityZone': ?availabilityZone,
      'blueprintId': ?blueprintId,
      'bundleId': ?bundleId,
      'cpuCount': ?cpuCount,
      'createdAt': ?createdAt,
      'ipAddressType': ?ipAddressType,
      'ipv6Addresses': ?ipv6Addresses,
      'isStaticIp': ?isStaticIp,
      'keyPairName': ?keyPairName,
      'name': ?name,
      'privateIpAddress': ?privateIpAddress,
      'publicIpAddress': ?publicIpAddress,
      'ramSize': ?ramSize,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'userData': ?userData,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addOn: pulumi.decodeOptionalObjectInput(
        map['addOn'],
        InstanceAddOn.fromMap,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      blueprintId: pulumi.decodeOptionalInput(
        map['blueprintId'],
        pulumi.decodeString,
      ),
      bundleId: pulumi.decodeOptionalInput(
        map['bundleId'],
        pulumi.decodeString,
      ),
      cpuCount: pulumi.decodeOptionalInput(map['cpuCount'], pulumi.decodeInt),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      ipv6Addresses: pulumi.decodeOptionalInput(
        map['ipv6Addresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isStaticIp: pulumi.decodeOptionalInput(
        map['isStaticIp'],
        pulumi.decodeBool,
      ),
      keyPairName: pulumi.decodeOptionalInput(
        map['keyPairName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      publicIpAddress: pulumi.decodeOptionalInput(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
      ramSize: pulumi.decodeOptionalInput(map['ramSize'], pulumi.decodeNumber),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userData: pulumi.decodeOptionalInput(
        map['userData'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
