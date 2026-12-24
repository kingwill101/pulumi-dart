// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDeploymentFrontendPrivate({
  /// The method of allocating the private IP to the NGINX Deployment.
  required final pulumi.Input<String> allocationMethod,

  /// The list of Public IP Resource IDs for this NGINX Deployment.
  required final pulumi.Input<String> ipAddress,

  /// The subnet resource ID of the NGINX Deployment.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationMethod': allocationMethod,
      'ipAddress': ipAddress,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationMethod: pulumi.decodeInput(
        map['allocationMethod'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
