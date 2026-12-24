// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enrolled_intune_app_response.dart';

/// The metadata of Intune enrollment.
class const IntuneEnrollmentMetadataResponse({
  /// The enrolled Intune apps.
  final pulumi.Input<List<EnrolledIntuneAppResponse>?>? appList,

  /// The id of the Intune enrollment credential.
  final pulumi.Input<String?>? credentialId,

  /// The expected duration of Intune applications and policies deployment.
  final pulumi.Input<int?>? expectedDeploymentDurationInMinute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appList':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnrolledIntuneAppResponse>,
            List<Map<String, dynamic>>
          >(
            appList,
            (value) =>
                pulumi.Input.encodeList<
                  EnrolledIntuneAppResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'credentialId': ?credentialId,
      'expectedDeploymentDurationInMinute': ?expectedDeploymentDurationInMinute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appList: pulumi.decodeOptionalInput(
        map['appList'],
        (value) =>
            pulumi.decodeObjectList(value, EnrolledIntuneAppResponse.fromMap),
      ),
      credentialId: pulumi.decodeOptionalInput(
        map['credentialId'],
        pulumi.decodeString,
      ),
      expectedDeploymentDurationInMinute: pulumi.decodeOptionalInput(
        map['expectedDeploymentDurationInMinute'],
        pulumi.decodeInt,
      ),
    );
  }
}
