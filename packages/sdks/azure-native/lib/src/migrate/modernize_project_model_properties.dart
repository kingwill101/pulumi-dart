// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migration_configuration.dart';

/// ModernizeProject properties.
class const ModernizeProjectModelProperties({
  /// MigrationConfiguration properties.
  final pulumi.Input<MigrationConfiguration?>? migrationConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'migrationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationConfiguration,
            Map<String, dynamic>
          >(migrationConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      migrationConfiguration: pulumi.decodeOptionalObjectInput(
        map['migrationConfiguration'],
        MigrationConfiguration.fromMap,
      ),
    );
  }
}
