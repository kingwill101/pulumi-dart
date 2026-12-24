// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDefaultVpc.
class const GetDefaultVpcResult({
  final List<String>? privateSubnetIds,
  final List<String>? publicSubnetIds,

  /// The VPC ID for the default VPC
  final String? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateSubnetIds': ?privateSubnetIds,
      'publicSubnetIds': ?publicSubnetIds,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateSubnetIds: pulumi.decodeOptional(
        map['privateSubnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicSubnetIds: pulumi.decodeOptional(
        map['publicSubnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
    );
  }
}
