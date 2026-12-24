// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'member_detector_feature_additional_configuration.dart';

/// {@template pulumi_guardduty_member_detector_feature_member_detector_feature_args_doc}
/// The set of arguments for MemberDetectorFeature.
/// {@endtemplate}
/// {@macro pulumi_guardduty_member_detector_feature_member_detector_feature_args_doc}
class const MemberDetectorFeatureArgs({
  /// Member account ID to be updated.
  required final pulumi.Input<String> accountId,

  /// Additional feature configuration block. If omitted, Terraform does not track changes to additional configurations that AWS manages for the feature. Removing a previously declared `additionalConfiguration` block leaves the setting unchanged in AWS; to change a setting, update its `status` instead. See below.
  final pulumi.Input<List<MemberDetectorFeatureAdditionalConfiguration>?>?
  additionalConfigurations,

  /// Amazon GuardDuty detector ID.
  required final pulumi.Input<String> detectorId,

  /// Name of the detector feature. Valid values: `S3_DATA_EVENTS`, `EKS_AUDIT_LOGS`, `EBS_MALWARE_PROTECTION`, `RDS_LOGIN_EVENTS`, `EKS_RUNTIME_MONITORING`,`RUNTIME_MONITORING`, `LAMBDA_NETWORK_LOGS`.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of the detector feature. Valid values: `ENABLED`, `DISABLED`.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'additionalConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<MemberDetectorFeatureAdditionalConfiguration>,
            List<Map<String, dynamic>>
          >(
            additionalConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  MemberDetectorFeatureAdditionalConfiguration,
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
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      additionalConfigurations: pulumi.decodeOptionalInput(
        map['additionalConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          MemberDetectorFeatureAdditionalConfiguration.fromMap,
        ),
      ),
      detectorId: pulumi.decodeInput(map['detectorId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
