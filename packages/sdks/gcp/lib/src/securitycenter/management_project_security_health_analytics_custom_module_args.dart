// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_project_security_health_analytics_custom_module_custom_config.dart';

/// {@template pulumi_securitycenter_management_project_security_health_analytics_custom_module_management_project_security_health_analytics_custom_module_args_doc}
/// The set of arguments for ManagementProjectSecurityHealthAnalyticsCustomModule.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_management_project_security_health_analytics_custom_module_management_project_security_health_analytics_custom_module_args_doc}
class const ManagementProjectSecurityHealthAnalyticsCustomModuleArgs({
  /// The user specified custom configuration for the module.
  /// Structure is documented below.
  final pulumi.Input<
    ManagementProjectSecurityHealthAnalyticsCustomModuleCustomConfig?
  >?
  customConfig,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The display name of the Security Health Analytics custom module. This
  /// display name becomes the finding category for all findings that are
  /// returned by this custom module. The display name must be between 1 and
  /// 128 characters, start with a lowercase letter, and contain alphanumeric
  /// characters or underscores only.
  final pulumi.Input<String?>? displayName,

  /// The enablement state of the custom module.
  /// Possible values are: `ENABLED`, `DISABLED`.
  final pulumi.Input<String?>? enablementState,

  /// Location ID of the parent organization. If not provided, 'global' will be used as the default location.
  final pulumi.Input<String?>? location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementProjectSecurityHealthAnalyticsCustomModuleCustomConfig,
            Map<String, dynamic>
          >(customConfig, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'enablementState': ?enablementState,
      'location': ?location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customConfig: pulumi.decodeOptionalObjectInput(
        map['customConfig'],
        ManagementProjectSecurityHealthAnalyticsCustomModuleCustomConfig
            .fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enablementState: pulumi.decodeOptionalInput(
        map['enablementState'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
