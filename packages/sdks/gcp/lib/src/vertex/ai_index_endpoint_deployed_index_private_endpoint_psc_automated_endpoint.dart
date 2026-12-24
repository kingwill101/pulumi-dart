// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiIndexEndpointDeployedIndexPrivateEndpointPscAutomatedEndpoint({
  /// (Output)
  /// ip Address created by the automated forwarding rule.
  final pulumi.Input<String?>? matchAddress,

  /// (Output)
  /// Corresponding network in pscAutomationConfigs.
  final pulumi.Input<String?>? network,

  /// (Output)
  /// Corresponding projectId in pscAutomationConfigs
  final pulumi.Input<String?>? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchAddress': ?matchAddress,
      'network': ?network,
      'projectId': ?projectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchAddress: pulumi.decodeOptionalInput(
        map['matchAddress'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
    );
  }
}
