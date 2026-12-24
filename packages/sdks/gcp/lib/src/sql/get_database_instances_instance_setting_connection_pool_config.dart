// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_database_instances_instance_setting_connection_pool_config_flag.dart';

class const GetDatabaseInstancesInstanceSettingConnectionPoolConfig({
  /// Whether Managed Connection Pool is enabled for this instance.
  required final pulumi.Input<bool> connectionPoolingEnabled,

  /// List of connection pool configuration flags
  required final pulumi.Input<
    List<GetDatabaseInstancesInstanceSettingConnectionPoolConfigFlag>
  >
  flags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionPoolingEnabled': connectionPoolingEnabled,
      'flags':
          pulumi.Input.mapInputValue<
            List<GetDatabaseInstancesInstanceSettingConnectionPoolConfigFlag>,
            List<Map<String, dynamic>>
          >(
            flags,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatabaseInstancesInstanceSettingConnectionPoolConfigFlag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionPoolingEnabled: pulumi.decodeInput(
        map['connectionPoolingEnabled'],
        pulumi.decodeBool,
      ),
      flags: pulumi.decodeInput(
        map['flags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatabaseInstancesInstanceSettingConnectionPoolConfigFlag.fromMap,
        ),
      ),
    );
  }
}
