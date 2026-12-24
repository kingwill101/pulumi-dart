// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_persistence_config_aof_config.dart';
import 'get_cluster_persistence_config_rdb_config.dart';

class const GetClusterPersistenceConfig({
  /// AOF configuration. This field will be ignored if mode is not AOF.
  required final pulumi.Input<List<GetClusterPersistenceConfigAofConfig>>
  aofConfigs,

  /// Optional. Controls whether Persistence features are enabled. If not provided, the existing value will be used.
  ///
  /// - DISABLED: 	Persistence (both backup and restore) is disabled for the cluster.
  /// - RDB: RDB based Persistence is enabled.
  /// - AOF: AOF based Persistence is enabled. Possible values: ["PERSISTENCE_MODE_UNSPECIFIED", "DISABLED", "RDB", "AOF"]
  required final pulumi.Input<String> mode,

  /// RDB configuration. This field will be ignored if mode is not RDB.
  required final pulumi.Input<List<GetClusterPersistenceConfigRdbConfig>>
  rdbConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aofConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterPersistenceConfigAofConfig>,
            List<Map<String, dynamic>>
          >(
            aofConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterPersistenceConfigAofConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mode': mode,
      'rdbConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterPersistenceConfigRdbConfig>,
            List<Map<String, dynamic>>
          >(
            rdbConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterPersistenceConfigRdbConfig,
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
          GetClusterPersistenceConfigAofConfig.fromMap,
        ),
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      rdbConfigs: pulumi.decodeInput(
        map['rdbConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterPersistenceConfigRdbConfig.fromMap,
        ),
      ),
    );
  }
}
