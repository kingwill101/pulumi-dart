// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_storage_resource_config_new_filestore_file_share.dart';

class const ClusterStorageResourceConfigNewFilestore({
  /// Description of the instance. Maximum of 2048 characters.
  final pulumi.Input<String?>? description,

  /// File system shares on the instance. Exactly one file share must be
  /// specified.
  /// Structure is documented below.
  required final pulumi.Input<
    List<ClusterStorageResourceConfigNewFilestoreFileShare>
  >
  fileShares,

  /// Name of the Filestore instance to create, in the format
  /// `projects/{project}/locations/{location}/instances/{instance}`
  required final pulumi.Input<String> filestore,

  /// Access protocol to use for all file shares in the instance. Defaults to NFS
  /// V3 if not set.
  /// Possible values:
  /// NFSV3
  /// NFSV41
  /// Possible values are: `PROTOCOL_UNSPECIFIED`, `NFSV3`, `NFSV41`.
  final pulumi.Input<String?>? protocol,

  /// Service tier to use for the instance.
  /// Possible values:
  /// ZONAL
  /// REGIONAL
  /// Possible values are: `TIER_UNSPECIFIED`, `ZONAL`, `REGIONAL`.
  required final pulumi.Input<String> tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'fileShares':
          pulumi.Input.mapInputValue<
            List<ClusterStorageResourceConfigNewFilestoreFileShare>,
            List<Map<String, dynamic>>
          >(
            fileShares,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterStorageResourceConfigNewFilestoreFileShare,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'filestore': filestore,
      'protocol': ?protocol,
      'tier': tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fileShares: pulumi.decodeInput(
        map['fileShares'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterStorageResourceConfigNewFilestoreFileShare.fromMap,
        ),
      ),
      filestore: pulumi.decodeInput(map['filestore'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      tier: pulumi.decodeInput(map['tier'], pulumi.decodeString),
    );
  }
}
