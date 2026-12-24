// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LaunchTemplatePlacement({
  /// The affinity setting for an instance on a Dedicated Host.
  final pulumi.Input<String?>? affinity,

  /// The Availability Zone for the instance.
  final pulumi.Input<String?>? availabilityZone,

  /// The ID of the placement group for the instance. Conflicts with `groupName`.
  final pulumi.Input<String?>? groupId,

  /// The name of the placement group for the instance. Conflicts with `groupId`.
  final pulumi.Input<String?>? groupName,

  /// The ID of the Dedicated Host for the instance.
  final pulumi.Input<String?>? hostId,

  /// The ARN of the Host Resource Group in which to launch instances.
  final pulumi.Input<String?>? hostResourceGroupArn,

  /// The number of the partition the instance should launch in. Valid only if the placement group strategy is set to partition.
  final pulumi.Input<int?>? partitionNumber,

  /// Reserved for future use.
  final pulumi.Input<String?>? spreadDomain,

  /// The tenancy of the instance (if the instance is running in a VPC). Can be `default`, `dedicated`, or `host`.
  final pulumi.Input<String?>? tenancy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'affinity': ?affinity,
      'availabilityZone': ?availabilityZone,
      'groupId': ?groupId,
      'groupName': ?groupName,
      'hostId': ?hostId,
      'hostResourceGroupArn': ?hostResourceGroupArn,
      'partitionNumber': ?partitionNumber,
      'spreadDomain': ?spreadDomain,
      'tenancy': ?tenancy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      affinity: pulumi.decodeOptionalInput(
        map['affinity'],
        pulumi.decodeString,
      ),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      groupName: pulumi.decodeOptionalInput(
        map['groupName'],
        pulumi.decodeString,
      ),
      hostId: pulumi.decodeOptionalInput(map['hostId'], pulumi.decodeString),
      hostResourceGroupArn: pulumi.decodeOptionalInput(
        map['hostResourceGroupArn'],
        pulumi.decodeString,
      ),
      partitionNumber: pulumi.decodeOptionalInput(
        map['partitionNumber'],
        pulumi.decodeInt,
      ),
      spreadDomain: pulumi.decodeOptionalInput(
        map['spreadDomain'],
        pulumi.decodeString,
      ),
      tenancy: pulumi.decodeOptionalInput(map['tenancy'], pulumi.decodeString),
    );
  }
}
