// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrganizationConfigurationFeatureAdditionalConfiguration({
  /// Status of the additional configuration that will be configured for the organization. Valid values: `NEW`, `ALL`, `NONE`.
  required final pulumi.Input<String> autoEnable,

  /// Name of the additional configuration for a feature that will be configured for the organization. Valid values: `EKS_ADDON_MANAGEMENT`, `ECS_FARGATE_AGENT_MANAGEMENT`, `EC2_AGENT_MANAGEMENT`, or `RDS_DATA_RISK`. `RDS_DATA_RISK` applies to the `RDS_LOGIN_EVENTS` feature. Refer to the [AWS Documentation](https://docs.aws.amazon.com/guardduty/latest/APIReference/API_DetectorAdditionalConfiguration.html) for the current list of supported values.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'autoEnable': autoEnable, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoEnable: pulumi.decodeInput(map['autoEnable'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
