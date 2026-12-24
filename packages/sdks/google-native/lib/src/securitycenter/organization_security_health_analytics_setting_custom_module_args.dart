// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_securitycenter_v1_custom_config.dart';
import 'organization_security_health_analytics_setting_custom_module_enablement_state.dart';

/// {@template pulumi_securitycenter_v1_organization_security_health_analytics_setting_custom_module_args_doc}
/// The set of arguments for OrganizationSecurityHealthAnalyticsSettingCustomModule.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_v1_organization_security_health_analytics_setting_custom_module_args_doc}
class const OrganizationSecurityHealthAnalyticsSettingCustomModuleArgs({
  /// The user specified custom configuration for the module.
  final pulumi.Input<GoogleCloudSecuritycenterV1CustomConfig?>? customConfig,

  /// The display name of the Security Health Analytics custom module. This display name becomes the finding category for all findings that are returned by this custom module. The display name must be between 1 and 128 characters, start with a lowercase letter, and contain alphanumeric characters or underscores only.
  final pulumi.Input<String?>? displayName,

  /// The enablement state of the custom module.
  final pulumi.Input<
    OrganizationSecurityHealthAnalyticsSettingCustomModuleEnablementState?
  >?
  enablementState,

  /// Immutable. The resource name of the custom module. Its format is "organizations/{organization}/securityHealthAnalyticsSettings/customModules/{customModule}", or "folders/{folder}/securityHealthAnalyticsSettings/customModules/{customModule}", or "projects/{project}/securityHealthAnalyticsSettings/customModules/{customModule}" The id {customModule} is server-generated and is not user settable. It will be a numeric id containing 1-20 digits.
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudSecuritycenterV1CustomConfig,
            Map<String, dynamic>
          >(customConfig, (value) => value.toMap()),
      'displayName': ?displayName,
      'enablementState':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationSecurityHealthAnalyticsSettingCustomModuleEnablementState,
            String
          >(enablementState, (value) => value.wireValue),
      'name': ?name,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customConfig: pulumi.decodeOptionalObjectInput(
        map['customConfig'],
        GoogleCloudSecuritycenterV1CustomConfig.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enablementState: pulumi.decodeEnumOptionalInput(
        map['enablementState'],
        OrganizationSecurityHealthAnalyticsSettingCustomModuleEnablementState
            .fromValue,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
