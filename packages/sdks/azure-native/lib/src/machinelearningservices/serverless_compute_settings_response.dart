// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServerlessComputeSettingsResponse({
  /// The resource ID of an existing virtual network subnet in which serverless compute nodes should be deployed
  final pulumi.Input<String?>? serverlessComputeCustomSubnet,

  /// The flag to signal if serverless compute nodes deployed in custom vNet would have no public IP addresses for a workspace with private endpoint
  final pulumi.Input<bool?>? serverlessComputeNoPublicIP,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serverlessComputeCustomSubnet': ?serverlessComputeCustomSubnet,
      'serverlessComputeNoPublicIP': ?serverlessComputeNoPublicIP,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serverlessComputeCustomSubnet: pulumi.decodeOptionalInput(
        map['serverlessComputeCustomSubnet'],
        pulumi.decodeString,
      ),
      serverlessComputeNoPublicIP: pulumi.decodeOptionalInput(
        map['serverlessComputeNoPublicIP'],
        pulumi.decodeBool,
      ),
    );
  }
}
