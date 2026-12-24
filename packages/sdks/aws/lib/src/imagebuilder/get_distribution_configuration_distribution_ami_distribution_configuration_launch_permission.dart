// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDistributionConfigurationDistributionAmiDistributionConfigurationLaunchPermission({
  /// Set of AWS Organization ARNs.
  required final pulumi.Input<List<String>> organizationArns,

  /// Set of AWS Organizational Unit ARNs.
  required final pulumi.Input<List<String>> organizationalUnitArns,

  /// Set of EC2 launch permission user groups.
  required final pulumi.Input<List<String>> userGroups,

  /// Set of AWS Account identifiers.
  required final pulumi.Input<List<String>> userIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationArns': organizationArns,
      'organizationalUnitArns': organizationalUnitArns,
      'userGroups': userGroups,
      'userIds': userIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationArns: pulumi.decodeInput(
        map['organizationArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      organizationalUnitArns: pulumi.decodeInput(
        map['organizationalUnitArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userGroups: pulumi.decodeInput(
        map['userGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userIds: pulumi.decodeInput(
        map['userIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
