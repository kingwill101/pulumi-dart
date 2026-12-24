// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_volume_bucket_with_server_file_system_nfs_user.dart';
import 'get_volume_bucket_with_server_key_vault.dart';
import 'get_volume_bucket_with_server_server.dart';

/// Result data returned by getVolumeBucketWithServer.
class const GetVolumeBucketWithServerResult({
  /// The CIFS username used by the bucket (only set when the bucket is configured for CIFS).
  final String? fileSystemCifsUsername,

  /// A `fileSystemNfsUser` block as defined below (only set when the bucket is configured for NFS).
  final List<GetVolumeBucketWithServerFileSystemNfsUser>? fileSystemNfsUsers,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A `keyVault` block as defined below (populated only when the bucket is configured against Azure Key Vault).
  final List<GetVolumeBucketWithServerKeyVault>? keyVaults,
  final String? name,
  final String? netappVolumeId,

  /// The volume sub-path mounted inside the bucket.
  final String? path,

  /// The bucket permission level (`ReadOnly` or `ReadWrite`).
  final String? permissions,

  /// The Common Name (CN) of the bucket server certificate.
  final String? serverCertificateCommonName,

  /// The expiry date of the bucket server certificate, in RFC3339 format.
  final String? serverCertificateExpiryDate,

  /// The IP address that backs the bucket endpoint.
  final String? serverIpAddress,

  /// A `server` block as defined below.
  final List<GetVolumeBucketWithServerServer>? servers,

  /// The credentials status of the bucket. Possible values are `NoCredentialsSet`, `CredentialsExpired` and `Active`.
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileSystemCifsUsername': ?fileSystemCifsUsername,
      'fileSystemNfsUsers': ?switch (fileSystemNfsUsers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVolumeBucketWithServerFileSystemNfsUser,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'keyVaults': ?switch (keyVaults) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVolumeBucketWithServerKeyVault,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'netappVolumeId': ?netappVolumeId,
      'path': ?path,
      'permissions': ?permissions,
      'serverCertificateCommonName': ?serverCertificateCommonName,
      'serverCertificateExpiryDate': ?serverCertificateExpiryDate,
      'serverIpAddress': ?serverIpAddress,
      'servers': ?switch (servers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetVolumeBucketWithServerServer,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileSystemCifsUsername: pulumi.decodeOptional(
        map['fileSystemCifsUsername'],
        pulumi.decodeString,
      ),
      fileSystemNfsUsers: pulumi.decodeOptional(
        map['fileSystemNfsUsers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVolumeBucketWithServerFileSystemNfsUser.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyVaults: pulumi.decodeOptional(
        map['keyVaults'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVolumeBucketWithServerKeyVault.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      netappVolumeId: pulumi.decodeOptional(
        map['netappVolumeId'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptional(map['path'], pulumi.decodeString),
      permissions: pulumi.decodeOptional(
        map['permissions'],
        pulumi.decodeString,
      ),
      serverCertificateCommonName: pulumi.decodeOptional(
        map['serverCertificateCommonName'],
        pulumi.decodeString,
      ),
      serverCertificateExpiryDate: pulumi.decodeOptional(
        map['serverCertificateExpiryDate'],
        pulumi.decodeString,
      ),
      serverIpAddress: pulumi.decodeOptional(
        map['serverIpAddress'],
        pulumi.decodeString,
      ),
      servers: pulumi.decodeOptional(
        map['servers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVolumeBucketWithServerServer.fromMap,
        ),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
