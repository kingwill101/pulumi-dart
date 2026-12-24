// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Setting resources.
class const SettingState({
  /// Boolean flag to enable/disable data access.
  final pulumi.Input<bool?>? enabled,

  /// The setting to manage. Possible values are `MCAS` , `WDATP`, `WDATP_EXCLUDE_LINUX_PUBLIC_PREVIEW`, `WDATP_UNIFIED_SOLUTION` and `Sentinel`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? settingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': ?enabled, 'settingName': ?settingName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      settingName: pulumi.decodeOptionalInput(
        map['settingName'],
        pulumi.decodeString,
      ),
    );
  }
}
