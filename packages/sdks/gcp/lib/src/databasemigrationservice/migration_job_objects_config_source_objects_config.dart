// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migration_job_objects_config_source_objects_config_object_config.dart';

class const MigrationJobObjectsConfigSourceObjectsConfig({
  /// The list of objects to migrate. Should only be set when
  /// `objectsSelectionType` is `SPECIFIED_OBJECTS`.
  /// Structure is documented below.
  final pulumi.Input<
    List<MigrationJobObjectsConfigSourceObjectsConfigObjectConfig>?
  >?
  objectConfigs,

  /// The objects selection type of the migration job. When set to
  /// `SPECIFIED_OBJECTS`, only the objects listed in `objectConfigs` are
  /// migrated. When set to `ALL_OBJECTS`, all objects available on the
  /// source are migrated.
  /// Possible values are: `ALL_OBJECTS`, `SPECIFIED_OBJECTS`.
  final pulumi.Input<String?>? objectsSelectionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'objectConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<MigrationJobObjectsConfigSourceObjectsConfigObjectConfig>,
            List<Map<String, dynamic>>
          >(
            objectConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  MigrationJobObjectsConfigSourceObjectsConfigObjectConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'objectsSelectionType': ?objectsSelectionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectConfigs: pulumi.decodeOptionalInput(
        map['objectConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          MigrationJobObjectsConfigSourceObjectsConfigObjectConfig.fromMap,
        ),
      ),
      objectsSelectionType: pulumi.decodeOptionalInput(
        map['objectsSelectionType'],
        pulumi.decodeString,
      ),
    );
  }
}
