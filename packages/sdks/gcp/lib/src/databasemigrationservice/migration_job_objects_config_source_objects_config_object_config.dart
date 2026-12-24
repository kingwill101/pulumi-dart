// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migration_job_objects_config_source_objects_config_object_config_object_identifier.dart';

class const MigrationJobObjectsConfigSourceObjectsConfigObjectConfig({
  /// The identifier of the migration job object.
  /// Structure is documented below.
  final pulumi.Input<
    MigrationJobObjectsConfigSourceObjectsConfigObjectConfigObjectIdentifier?
  >?
  objectIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'objectIdentifier':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationJobObjectsConfigSourceObjectsConfigObjectConfigObjectIdentifier,
            Map<String, dynamic>
          >(objectIdentifier, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objectIdentifier: pulumi.decodeOptionalObjectInput(
        map['objectIdentifier'],
        MigrationJobObjectsConfigSourceObjectsConfigObjectConfigObjectIdentifier
            .fromMap,
      ),
    );
  }
}
