// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network Manager Deployment Status.
class const NetworkManagerDeploymentStatusResponse({
  /// Commit Time.
  final pulumi.Input<String?>? commitTime,

  /// List of configuration ids.
  final pulumi.Input<List<String>?>? configurationIds,

  /// Deployment Status.
  final pulumi.Input<String?>? deploymentStatus,

  /// Configuration Deployment Type.
  final pulumi.Input<String?>? deploymentType,

  /// Error Message.
  final pulumi.Input<String?>? errorMessage,

  /// Region Name.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commitTime': ?commitTime,
      'configurationIds': ?configurationIds,
      'deploymentStatus': ?deploymentStatus,
      'deploymentType': ?deploymentType,
      'errorMessage': ?errorMessage,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commitTime: pulumi.decodeOptionalInput(
        map['commitTime'],
        pulumi.decodeString,
      ),
      configurationIds: pulumi.decodeOptionalInput(
        map['configurationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deploymentStatus: pulumi.decodeOptionalInput(
        map['deploymentStatus'],
        pulumi.decodeString,
      ),
      deploymentType: pulumi.decodeOptionalInput(
        map['deploymentType'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
