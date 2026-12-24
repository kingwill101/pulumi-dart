// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DnsZonePeeringConfig({
  /// The name of the producer VPC network.
  required final pulumi.Input<String> targetNetworkId,

  /// The ID of the project that contains the producer VPC network.
  required final pulumi.Input<String> targetProjectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetNetworkId': targetNetworkId,
      'targetProjectId': targetProjectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetNetworkId: pulumi.decodeInput(
        map['targetNetworkId'],
        pulumi.decodeString,
      ),
      targetProjectId: pulumi.decodeInput(
        map['targetProjectId'],
        pulumi.decodeString,
      ),
    );
  }
}
