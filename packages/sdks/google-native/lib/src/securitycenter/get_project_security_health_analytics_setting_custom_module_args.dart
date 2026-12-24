// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securitycenter_v1_get_project_security_health_analytics_setting_custom_module_args_doc}
/// Arguments for getProjectSecurityHealthAnalyticsSettingCustomModule.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_v1_get_project_security_health_analytics_setting_custom_module_args_doc}
class const GetProjectSecurityHealthAnalyticsSettingCustomModuleArgs({
  required final pulumi.Input<String> customModuleId,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customModuleId': customModuleId,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customModuleId: pulumi.decodeInput(
        map['customModuleId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
