// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securitycenter_v1_get_folder_security_health_analytics_setting_custom_module_args_doc}
/// Arguments for getFolderSecurityHealthAnalyticsSettingCustomModule.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_v1_get_folder_security_health_analytics_setting_custom_module_args_doc}
class const GetFolderSecurityHealthAnalyticsSettingCustomModuleArgs({
  required final pulumi.Input<String> customModuleId,
  required final pulumi.Input<String> folderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customModuleId': customModuleId,
      'folderId': folderId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customModuleId: pulumi.decodeInput(
        map['customModuleId'],
        pulumi.decodeString,
      ),
      folderId: pulumi.decodeInput(map['folderId'], pulumi.decodeString),
    );
  }
}
