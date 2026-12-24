// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirehoseDeliveryStreamSnowflakeConfigurationSnowflakeRoleConfiguration({
  /// Whether the Snowflake role is enabled.
  final pulumi.Input<bool?>? enabled,

  /// Snowflake role.
  final pulumi.Input<String?>? snowflakeRole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'snowflakeRole': ?snowflakeRole,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      snowflakeRole: pulumi.decodeOptionalInput(
        map['snowflakeRole'],
        pulumi.decodeString,
      ),
    );
  }
}
