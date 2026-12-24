// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_domain_settings_docker_settings.dart';
import 'domain_domain_settings_rstudio_server_pro_domain_settings.dart';
import 'domain_domain_settings_trusted_identity_propagation_settings.dart';

class const DomainDomainSettings({
  /// A collection of settings that configure the domain’s Docker interaction. see `dockerSettings` Block below.
  final pulumi.Input<DomainDomainSettingsDockerSettings?>? dockerSettings,

  /// The configuration for attaching a SageMaker AI user profile name to the execution role as a sts:SourceIdentity key [AWS Docs](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_credentials_temp_control-access_monitor.html). Valid values are `USER_PROFILE_NAME` and `DISABLED`.
  final pulumi.Input<String?>? executionRoleIdentityConfig,

  /// A collection of settings that configure the RStudioServerPro Domain-level app. see `rStudioServerProDomainSettings` Block below.
  final pulumi.Input<DomainDomainSettingsRStudioServerProDomainSettings?>?
  rStudioServerProDomainSettings,

  /// Security groups for the VPC that the Domain uses for communication between Domain-level apps and user apps.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// Configuration for trusted identity propagation. See the `trustedIdentityPropagationSettings` Block below.
  final pulumi.Input<DomainDomainSettingsTrustedIdentityPropagationSettings?>?
  trustedIdentityPropagationSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dockerSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDomainSettingsDockerSettings,
            Map<String, dynamic>
          >(dockerSettings, (value) => value.toMap()),
      'executionRoleIdentityConfig': ?executionRoleIdentityConfig,
      'rStudioServerProDomainSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDomainSettingsRStudioServerProDomainSettings,
            Map<String, dynamic>
          >(rStudioServerProDomainSettings, (value) => value.toMap()),
      'securityGroupIds': ?securityGroupIds,
      'trustedIdentityPropagationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDomainSettingsTrustedIdentityPropagationSettings,
            Map<String, dynamic>
          >(trustedIdentityPropagationSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dockerSettings: pulumi.decodeOptionalObjectInput(
        map['dockerSettings'],
        DomainDomainSettingsDockerSettings.fromMap,
      ),
      executionRoleIdentityConfig: pulumi.decodeOptionalInput(
        map['executionRoleIdentityConfig'],
        pulumi.decodeString,
      ),
      rStudioServerProDomainSettings: pulumi.decodeOptionalObjectInput(
        map['rStudioServerProDomainSettings'],
        DomainDomainSettingsRStudioServerProDomainSettings.fromMap,
      ),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trustedIdentityPropagationSettings: pulumi.decodeOptionalObjectInput(
        map['trustedIdentityPropagationSettings'],
        DomainDomainSettingsTrustedIdentityPropagationSettings.fromMap,
      ),
    );
  }
}
