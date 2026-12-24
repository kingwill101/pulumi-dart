// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceRegionVpcSettings({
  /// The identifiers of the subnets for the directory servers.
  required final pulumi.Input<List<String>> subnetIds,

  /// The identifier of the VPC in which to create the directory.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subnetIds': subnetIds, 'vpcId': vpcId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subnetIds: pulumi.decodeInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
