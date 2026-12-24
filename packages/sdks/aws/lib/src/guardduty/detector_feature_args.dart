// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'detector_feature_additional_configuration.dart';

/// {@template pulumi_guardduty_detector_feature_detector_feature_args_doc}
/// The set of arguments for DetectorFeature.
/// {@endtemplate}
/// {@macro pulumi_guardduty_detector_feature_detector_feature_args_doc}
class const DetectorFeatureArgs({
  /// Additional feature configuration block for features `EKS_RUNTIME_MONITORING`, `RUNTIME_MONITORING` or `RDS_LOGIN_EVENTS`. If omitted, Terraform does not track changes to additional configurations that AWS manages for the feature. Removing a previously declared `additionalConfiguration` block leaves the setting unchanged in AWS; to change a setting, update its `status` instead. See below.
  final pulumi.Input<List<DetectorFeatureAdditionalConfiguration>?>?
  additionalConfigurations,

  /// Amazon GuardDuty detector ID.
  required final pulumi.Input<String> detectorId,

  /// Name of the detector feature. Valid values: `S3_DATA_EVENTS`, `EKS_AUDIT_LOGS`, `EBS_MALWARE_PROTECTION`, `RDS_LOGIN_EVENTS`, `EKS_RUNTIME_MONITORING`, `LAMBDA_NETWORK_LOGS`, `RUNTIME_MONITORING`, `AI_PROTECTION`, `AI_ANALYST`. Only one of two features `EKS_RUNTIME_MONITORING` or `RUNTIME_MONITORING` can be added, adding both features will cause an error. Refer to the [AWS Documentation](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_DetectorFeatureConfiguration.html) for the current list of supported values.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of the detector feature. Valid values: `ENABLED`, `DISABLED`.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<DetectorFeatureAdditionalConfiguration>,
            List<Map<String, dynamic>>
          >(
            additionalConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  DetectorFeatureAdditionalConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'detectorId': detectorId,
      'name': ?name,
      'region': ?region,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalConfigurations: pulumi.decodeOptionalInput(
        map['additionalConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          DetectorFeatureAdditionalConfiguration.fromMap,
        ),
      ),
      detectorId: pulumi.decodeInput(map['detectorId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
