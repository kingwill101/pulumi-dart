// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeploymentFrontendPrivate({
  /// Specify the method for allocating the private IP. Possible values are `Static` and `Dynamic`.
  required final pulumi.Input<String> allocationMethod,

  /// Specify the private IP Address.
  required final pulumi.Input<String> ipAddress,

  /// Specify the Subnet Resource ID for this NGINX Deployment.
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
