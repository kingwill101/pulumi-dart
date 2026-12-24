// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeploymentNetworkInterface({
  /// Specify The Subnet Resource ID for this NGINX Deployment.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subnetId': subnetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
