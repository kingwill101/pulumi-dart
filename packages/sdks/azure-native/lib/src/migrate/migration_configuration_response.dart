// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// MigrationConfiguration properties.
class const MigrationConfigurationResponse({
  /// Gets or sets the key vault resource Id.
  final pulumi.Input<String?>? keyVaultResourceId,

  /// Gets or sets the migration solution resource Id.
  final pulumi.Input<String?>? migrationSolutionResourceId,

  /// Gets or sets the storage account resource Id.
  final pulumi.Input<String?>? storageAccountResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultResourceId': ?keyVaultResourceId,
      'migrationSolutionResourceId': ?migrationSolutionResourceId,
      'storageAccountResourceId': ?storageAccountResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultResourceId: pulumi.decodeOptionalInput(
        map['keyVaultResourceId'],
        pulumi.decodeString,
      ),
      migrationSolutionResourceId: pulumi.decodeOptionalInput(
        map['migrationSolutionResourceId'],
        pulumi.decodeString,
      ),
      storageAccountResourceId: pulumi.decodeOptionalInput(
        map['storageAccountResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
