// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionConfigurationDistributionAmiDistributionConfigurationLaunchPermission({
  /// Set of AWS Organization ARNs to assign.
  final pulumi.Input<List<String>?>? organizationArns,

  /// Set of AWS Organizational Unit ARNs to assign.
  final pulumi.Input<List<String>?>? organizationalUnitArns,

  /// Set of EC2 launch permission user groups to assign. Use `all` to distribute a public AMI.
  final pulumi.Input<List<String>?>? userGroups,

  /// Set of AWS Account identifiers to assign.
  final pulumi.Input<List<String>?>? userIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationArns': ?organizationArns,
      'organizationalUnitArns': ?organizationalUnitArns,
      'userGroups': ?userGroups,
      'userIds': ?userIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationArns: pulumi.decodeOptionalInput(
        map['organizationArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      organizationalUnitArns: pulumi.decodeOptionalInput(
        map['organizationalUnitArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userGroups: pulumi.decodeOptionalInput(
        map['userGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userIds: pulumi.decodeOptionalInput(
        map['userIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
