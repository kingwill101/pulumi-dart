// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_volume_cloud_sql_instance.dart';
import 'instance_volume_empty_dir.dart';
import 'instance_volume_gcs.dart';
import 'instance_volume_nfs.dart';
import 'instance_volume_secret.dart';

class const InstanceVolume({
  /// For Cloud SQL volumes, contains the specific instances that should be mounted. Visit https://cloud.google.com/sql/docs/mysql/connect-run for more information on how to connect Cloud SQL and Cloud Run.
  /// Structure is documented below.
  final pulumi.Input<InstanceVolumeCloudSqlInstance?>? cloudSqlInstance,

  /// Ephemeral storage used as a shared volume.
  /// Structure is documented below.
  final pulumi.Input<InstanceVolumeEmptyDir?>? emptyDir,

  /// Cloud Storage bucket mounted as a volume using GCSFuse. This feature is only supported in the gen2 execution environment.
  /// Structure is documented below.
  final pulumi.Input<InstanceVolumeGcs?>? gcs,

  /// Volume's name.
  required final pulumi.Input<String> name,

  /// Represents an NFS mount.
  /// Structure is documented below.
  final pulumi.Input<InstanceVolumeNfs?>? nfs,

  /// Secret represents a secret that should populate this volume. More info: https://kubernetes.io/docs/concepts/storage/volumes#secret
  /// Structure is documented below.
  final pulumi.Input<InstanceVolumeSecret?>? secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudSqlInstance':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceVolumeCloudSqlInstance,
            Map<String, dynamic>
          >(cloudSqlInstance, (value) => value.toMap()),
      'emptyDir':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceVolumeEmptyDir,
            Map<String, dynamic>
          >(emptyDir, (value) => value.toMap()),
      'gcs':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceVolumeGcs,
            Map<String, dynamic>
          >(gcs, (value) => value.toMap()),
      'name': name,
      'nfs':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceVolumeNfs,
            Map<String, dynamic>
          >(nfs, (value) => value.toMap()),
      'secret':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceVolumeSecret,
            Map<String, dynamic>
          >(secret, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudSqlInstance: pulumi.decodeOptionalObjectInput(
        map['cloudSqlInstance'],
        InstanceVolumeCloudSqlInstance.fromMap,
      ),
      emptyDir: pulumi.decodeOptionalObjectInput(
        map['emptyDir'],
        InstanceVolumeEmptyDir.fromMap,
      ),
      gcs: pulumi.decodeOptionalObjectInput(
        map['gcs'],
        InstanceVolumeGcs.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nfs: pulumi.decodeOptionalObjectInput(
        map['nfs'],
        InstanceVolumeNfs.fromMap,
      ),
      secret: pulumi.decodeOptionalObjectInput(
        map['secret'],
        InstanceVolumeSecret.fromMap,
      ),
    );
  }
}
