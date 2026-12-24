// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IntegrationRuntimeSsisExpressVnetIntegration({
  /// id of the subnet to which the nodes of the Azure-SSIS Integration Runtime will be added.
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
