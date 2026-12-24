// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_instance_settings_connection_pool_config_flag.dart';

class const DatabaseInstanceSettingsConnectionPoolConfig({
  /// True if the manager connection pooling configuration is enabled.
  final pulumi.Input<bool?>? connectionPoolingEnabled,

  /// List of connection pool configuration flags
  final pulumi.Input<List<DatabaseInstanceSettingsConnectionPoolConfigFlag>?>?
  flags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionPoolingEnabled': ?connectionPoolingEnabled,
      'flags':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatabaseInstanceSettingsConnectionPoolConfigFlag>,
            List<Map<String, dynamic>>
          >(
            flags,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseInstanceSettingsConnectionPoolConfigFlag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionPoolingEnabled: pulumi.decodeOptionalInput(
        map['connectionPoolingEnabled'],
        pulumi.decodeBool,
      ),
      flags: pulumi.decodeOptionalInput(
        map['flags'],
        (value) => pulumi.decodeObjectList(
          value,
          DatabaseInstanceSettingsConnectionPoolConfigFlag.fromMap,
        ),
      ),
    );
  }
}
