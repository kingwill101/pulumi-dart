// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securitycenter_setting_setting_args_doc}
/// The set of arguments for Setting.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_setting_setting_args_doc}
class const SettingArgs({
  /// Boolean flag to enable/disable data access.
  required final pulumi.Input<bool> enabled,

  /// The setting to manage. Possible values are `MCAS` , `WDATP`, `WDATP_EXCLUDE_LINUX_PUBLIC_PREVIEW`, `WDATP_UNIFIED_SOLUTION` and `Sentinel`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> settingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'settingName': settingName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      settingName: pulumi.decodeInput(map['settingName'], pulumi.decodeString),
    );
  }
}
