// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_exascale_db_storage_vaults_exascale_db_storage_vault.dart';

/// Result data returned by getExascaleDbStorageVaults.
class const GetExascaleDbStorageVaultsResult({
  /// A list of ExascaleDbStorageVaults. See gcp.oracledatabase.ExascaleDbStorageVault resource for details of the available attributes.
  final List<GetExascaleDbStorageVaultsExascaleDbStorageVault>?
  exascaleDbStorageVaults,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exascaleDbStorageVaults': ?switch (exascaleDbStorageVaults) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetExascaleDbStorageVaultsExascaleDbStorageVault,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'location': ?location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exascaleDbStorageVaults: pulumi.decodeOptional(
        map['exascaleDbStorageVaults'],
        (value) => pulumi.decodeObjectList(
          value,
          GetExascaleDbStorageVaultsExascaleDbStorageVault.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
