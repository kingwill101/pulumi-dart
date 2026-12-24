// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsFunctionAppStickySettings({
  /// A list of `appSetting` names that the Windows Function App will not swap between Slots when a swap operation is triggered.
  final pulumi.Input<List<String>?>? appSettingNames,

  /// A list of `connectionString` names that the Windows Function App will not swap between Slots when a swap operation is triggered.
  final pulumi.Input<List<String>?>? connectionStringNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appSettingNames': ?appSettingNames,
      'connectionStringNames': ?connectionStringNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appSettingNames: pulumi.decodeOptionalInput(
        map['appSettingNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectionStringNames: pulumi.decodeOptionalInput(
        map['connectionStringNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
