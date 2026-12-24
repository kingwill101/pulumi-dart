// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defender CSPM Permissions Management discovery configuration
class const DefenderCspmAwsOfferingCiemCiemDiscoveryResponse({
  /// The cloud role ARN in AWS for Permissions Management discovery
  final pulumi.Input<String?>? cloudRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cloudRoleArn': ?cloudRoleArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudRoleArn: pulumi.decodeOptionalInput(
        map['cloudRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}
