// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_configuration_feature_additional_configuration.dart';

/// {@template pulumi_guardduty_organization_configuration_feature_organization_configuration_feature_args_doc}
/// The set of arguments for OrganizationConfigurationFeature.
/// {@endtemplate}
/// {@macro pulumi_guardduty_organization_configuration_feature_organization_configuration_feature_args_doc}
class const OrganizationConfigurationFeatureArgs({
  /// Additional feature configuration block for features `EKS_RUNTIME_MONITORING` or `RUNTIME_MONITORING`, or `RDS_LOGIN_EVENTS`. If omitted, Terraform does not track changes to additional configurations that AWS manages for the feature. Removing a previously declared `additionalConfiguration` block leaves the setting unchanged in AWS; to change a setting, update its `autoEnable` instead.  See below.
  final pulumi.Input<
    List<OrganizationConfigurationFeatureAdditionalConfiguration>?
  >?
  additionalConfigurations,

  /// Status of the feature that is configured for the member accounts within the organization. Valid values: `NEW`, `ALL`, `NONE`.
  required final pulumi.Input<String> autoEnable,

  /// ID of the detector that configures the delegated administrator.
  required final pulumi.Input<String> detectorId,

  /// Name of the feature that will be configured for the organization. Valid values: `S3_DATA_EVENTS`, `EKS_AUDIT_LOGS`, `EBS_MALWARE_PROTECTION`, `RDS_LOGIN_EVENTS`, `EKS_RUNTIME_MONITORING`, `LAMBDA_NETWORK_LOGS`, `RUNTIME_MONITORING`, `AI_PROTECTION`. Only one of two features `EKS_RUNTIME_MONITORING` or `RUNTIME_MONITORING` can be added, adding both features will cause an error. Refer to the [AWS Documentation](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_OrganizationFeatureConfiguration.html) for the current list of supported values.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<OrganizationConfigurationFeatureAdditionalConfiguration>,
            List<Map<String, dynamic>>
          >(
            additionalConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  OrganizationConfigurationFeatureAdditionalConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoEnable': autoEnable,
      'detectorId': detectorId,
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalConfigurations: pulumi.decodeOptionalInput(
        map['additionalConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          OrganizationConfigurationFeatureAdditionalConfiguration.fromMap,
        ),
      ),
      autoEnable: pulumi.decodeInput(map['autoEnable'], pulumi.decodeString),
      detectorId: pulumi.decodeInput(map['detectorId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
