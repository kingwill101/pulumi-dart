// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SyncCloudEndpoint resources.
class const SyncCloudEndpointState({
  /// The Storage Share name to be synchronized in this Storage Sync Cloud Endpoint. Changing this forces a new Storage Sync Cloud Endpoint to be created.
  final pulumi.Input<String?>? fileShareName,

  /// The name which should be used for this Storage Sync Cloud Endpoint. Changing this forces a new Storage Sync Cloud Endpoint to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Storage Account where the Storage Share exists. Changing this forces a new Storage Sync Cloud Endpoint to be created.
  final pulumi.Input<String?>? storageAccountId,

  /// The Tenant ID of the Storage Account where the Storage Share exists. Changing this forces a new Storage Sync Cloud Endpoint to be created. Defaults to the current tenant id.
  final pulumi.Input<String?>? storageAccountTenantId,

  /// The ID of the Storage Sync Group where this Cloud Endpoint should be created. Changing this forces a new Storage Sync Cloud Endpoint to be created.
  final pulumi.Input<String?>? storageSyncGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileShareName': ?fileShareName,
      'name': ?name,
      'storageAccountId': ?storageAccountId,
      'storageAccountTenantId': ?storageAccountTenantId,
      'storageSyncGroupId': ?storageSyncGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileShareName: pulumi.decodeOptionalInput(
        map['fileShareName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageAccountTenantId: pulumi.decodeOptionalInput(
        map['storageAccountTenantId'],
        pulumi.decodeString,
      ),
      storageSyncGroupId: pulumi.decodeOptionalInput(
        map['storageSyncGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
