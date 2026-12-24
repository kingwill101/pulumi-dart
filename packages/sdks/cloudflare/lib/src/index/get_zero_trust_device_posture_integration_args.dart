// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_device_posture_integration_get_zero_trust_device_posture_integration_args_doc}
/// Arguments for getZeroTrustDevicePostureIntegration.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_device_posture_integration_get_zero_trust_device_posture_integration_args_doc}
class const GetZeroTrustDevicePostureIntegrationArgs({
  final pulumi.Input<String?>? accountId,

  /// API UUID.
  required final pulumi.Input<String> integrationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'integrationId': integrationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      integrationId: pulumi.decodeInput(
        map['integrationId'],
        pulumi.decodeString,
      ),
    );
  }
}
