// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_persistence_config_aof_config.dart';
import 'instance_persistence_config_rdb_config.dart';

class const InstancePersistenceConfig({
  /// Configuration for AOF based persistence.
  /// Structure is documented below.
  final pulumi.Input<InstancePersistenceConfigAofConfig?>? aofConfig,

  /// Optional. Current persistence mode.
  /// Possible values:
  /// DISABLED
  /// RDB
  /// AOF
  /// Possible values are: `DISABLED`, `RDB`, `AOF`.
  final pulumi.Input<String?>? mode,

  /// Configuration for RDB based persistence.
  /// Structure is documented below.
  final pulumi.Input<InstancePersistenceConfigRdbConfig?>? rdbConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aofConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstancePersistenceConfigAofConfig,
            Map<String, dynamic>
          >(aofConfig, (value) => value.toMap()),
      'mode': ?mode,
      'rdbConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstancePersistenceConfigRdbConfig,
            Map<String, dynamic>
          >(rdbConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aofConfig: pulumi.decodeOptionalObjectInput(
        map['aofConfig'],
        InstancePersistenceConfigAofConfig.fromMap,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      rdbConfig: pulumi.decodeOptionalObjectInput(
        map['rdbConfig'],
        InstancePersistenceConfigRdbConfig.fromMap,
      ),
    );
  }
}
