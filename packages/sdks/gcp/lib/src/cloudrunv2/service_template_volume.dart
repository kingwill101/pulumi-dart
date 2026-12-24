// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_template_volume_cloud_sql_instance.dart';
import 'service_template_volume_empty_dir.dart';
import 'service_template_volume_gcs.dart';
import 'service_template_volume_nfs.dart';
import 'service_template_volume_secret.dart';

class const ServiceTemplateVolume({
  /// For Cloud SQL volumes, contains the specific instances that should be mounted. Visit https://cloud.google.com/sql/docs/mysql/connect-run for more information on how to connect Cloud SQL and Cloud Run.
  /// Structure is documented below.
  final pulumi.Input<ServiceTemplateVolumeCloudSqlInstance?>? cloudSqlInstance,

  /// Ephemeral storage used as a shared volume.
  /// Structure is documented below.
  final pulumi.Input<ServiceTemplateVolumeEmptyDir?>? emptyDir,

  /// Cloud Storage bucket mounted as a volume using GCSFuse. This feature is only supported in the gen2 execution environment.
  /// Structure is documented below.
  final pulumi.Input<ServiceTemplateVolumeGcs?>? gcs,

  /// Volume's name.
  required final pulumi.Input<String> name,

  /// Represents an NFS mount.
  /// Structure is documented below.
  final pulumi.Input<ServiceTemplateVolumeNfs?>? nfs,

  /// Secret represents a secret that should populate this volume. More info: https://kubernetes.io/docs/concepts/storage/volumes#secret
  /// Structure is documented below.
  final pulumi.Input<ServiceTemplateVolumeSecret?>? secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudSqlInstance':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTemplateVolumeCloudSqlInstance,
            Map<String, dynamic>
          >(cloudSqlInstance, (value) => value.toMap()),
      'emptyDir':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTemplateVolumeEmptyDir,
            Map<String, dynamic>
          >(emptyDir, (value) => value.toMap()),
      'gcs':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTemplateVolumeGcs,
            Map<String, dynamic>
          >(gcs, (value) => value.toMap()),
      'name': name,
      'nfs':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTemplateVolumeNfs,
            Map<String, dynamic>
          >(nfs, (value) => value.toMap()),
      'secret':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTemplateVolumeSecret,
            Map<String, dynamic>
          >(secret, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudSqlInstance: pulumi.decodeOptionalObjectInput(
        map['cloudSqlInstance'],
        ServiceTemplateVolumeCloudSqlInstance.fromMap,
      ),
      emptyDir: pulumi.decodeOptionalObjectInput(
        map['emptyDir'],
        ServiceTemplateVolumeEmptyDir.fromMap,
      ),
      gcs: pulumi.decodeOptionalObjectInput(
        map['gcs'],
        ServiceTemplateVolumeGcs.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nfs: pulumi.decodeOptionalObjectInput(
        map['nfs'],
        ServiceTemplateVolumeNfs.fromMap,
      ),
      secret: pulumi.decodeOptionalObjectInput(
        map['secret'],
        ServiceTemplateVolumeSecret.fromMap,
      ),
    );
  }
}
