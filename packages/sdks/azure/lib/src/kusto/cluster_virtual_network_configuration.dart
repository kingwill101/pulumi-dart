// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterVirtualNetworkConfiguration({
  required final pulumi.Input<String> dataManagementPublicIpId,
  required final pulumi.Input<String> enginePublicIpId,
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataManagementPublicIpId': dataManagementPublicIpId,
      'enginePublicIpId': enginePublicIpId,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataManagementPublicIpId: pulumi.decodeInput(
        map['dataManagementPublicIpId'],
        pulumi.decodeString,
      ),
      enginePublicIpId: pulumi.decodeInput(
        map['enginePublicIpId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
