// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The redundancy Settings of a Vault
class const VaultPropertiesRedundancySettings({
  /// Flag to show if Cross Region Restore is enabled on the Vault or not
  final pulumi.Input<dynamic>? crossRegionRestore,

  /// The storage redundancy setting of a vault
  final pulumi.Input<dynamic>? standardTierStorageRedundancy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossRegionRestore': ?crossRegionRestore,
      'standardTierStorageRedundancy': ?standardTierStorageRedundancy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossRegionRestore: pulumi.decodeOptionalInput(
        map['crossRegionRestore'],
        (value) => value,
      ),
      standardTierStorageRedundancy: pulumi.decodeOptionalInput(
        map['standardTierStorageRedundancy'],
        (value) => value,
      ),
    );
  }
}
