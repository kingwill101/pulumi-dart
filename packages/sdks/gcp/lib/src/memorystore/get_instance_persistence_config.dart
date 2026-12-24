// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_persistence_config_aof_config.dart';
import 'get_instance_persistence_config_rdb_config.dart';

class const GetInstancePersistenceConfig({
  /// Configuration for AOF based persistence.
  required final pulumi.Input<List<GetInstancePersistenceConfigAofConfig>>
  aofConfigs,

  /// Optional. Current persistence mode.
  /// Possible values:
  /// DISABLED
  /// RDB
  /// AOF Possible values: ["DISABLED", "RDB", "AOF"]
  required final pulumi.Input<String> mode,

  /// Configuration for RDB based persistence.
  required final pulumi.Input<List<GetInstancePersistenceConfigRdbConfig>>
  rdbConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aofConfigs':
          pulumi.Input.mapInputValue<
            List<GetInstancePersistenceConfigAofConfig>,
            List<Map<String, dynamic>>
          >(
            aofConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstancePersistenceConfigAofConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mode': mode,
      'rdbConfigs':
          pulumi.Input.mapInputValue<
            List<GetInstancePersistenceConfigRdbConfig>,
            List<Map<String, dynamic>>
          >(
            rdbConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstancePersistenceConfigRdbConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aofConfigs: pulumi.decodeInput(
        map['aofConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstancePersistenceConfigAofConfig.fromMap,
        ),
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      rdbConfigs: pulumi.decodeInput(
        map['rdbConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstancePersistenceConfigRdbConfig.fromMap,
        ),
      ),
    );
  }
}
