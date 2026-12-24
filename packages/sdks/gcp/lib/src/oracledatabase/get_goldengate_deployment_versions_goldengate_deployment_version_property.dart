// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGoldengateDeploymentVersionsGoldengateDeploymentVersionProperty({
  /// The deployment type of the Goldengate Deployment Version resource.
  required final pulumi.Input<String> deploymentType,

  /// The OGG version of the Goldengate Deployment Version resource.
  required final pulumi.Input<String> oggVersion,

  /// The release time of the Goldengate Deployment Version resource.
  required final pulumi.Input<String> releaseTime,

  /// The release type of the Goldengate Deployment Version resource.
  required final pulumi.Input<String> releaseType,

  /// Specifies whether this version has a security fix.
  required final pulumi.Input<bool> securityFix,

  /// The support end time of the Goldengate Deployment Version resource.
  required final pulumi.Input<String> supportEndTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentType': deploymentType,
      'oggVersion': oggVersion,
      'releaseTime': releaseTime,
      'releaseType': releaseType,
      'securityFix': securityFix,
      'supportEndTime': supportEndTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentType: pulumi.decodeInput(
        map['deploymentType'],
        pulumi.decodeString,
      ),
      oggVersion: pulumi.decodeInput(map['oggVersion'], pulumi.decodeString),
      releaseTime: pulumi.decodeInput(map['releaseTime'], pulumi.decodeString),
      releaseType: pulumi.decodeInput(map['releaseType'], pulumi.decodeString),
      securityFix: pulumi.decodeInput(map['securityFix'], pulumi.decodeBool),
      supportEndTime: pulumi.decodeInput(
        map['supportEndTime'],
        pulumi.decodeString,
      ),
    );
  }
}
