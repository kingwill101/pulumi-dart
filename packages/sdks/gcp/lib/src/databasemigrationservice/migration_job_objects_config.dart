// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migration_job_objects_config_source_objects_config.dart';

class const MigrationJobObjectsConfig({
  /// Configuration for the source objects to be migrated.
  /// Structure is documented below.
  final pulumi.Input<MigrationJobObjectsConfigSourceObjectsConfig?>?
  sourceObjectsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceObjectsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationJobObjectsConfigSourceObjectsConfig,
            Map<String, dynamic>
          >(sourceObjectsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceObjectsConfig: pulumi.decodeOptionalObjectInput(
        map['sourceObjectsConfig'],
        MigrationJobObjectsConfigSourceObjectsConfig.fromMap,
      ),
    );
  }
}
