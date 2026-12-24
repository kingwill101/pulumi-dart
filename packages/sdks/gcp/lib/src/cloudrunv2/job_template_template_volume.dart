// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_template_volume_cloud_sql_instance.dart';
import 'job_template_template_volume_empty_dir.dart';
import 'job_template_template_volume_gcs.dart';
import 'job_template_template_volume_nfs.dart';
import 'job_template_template_volume_secret.dart';

class const JobTemplateTemplateVolume({
  /// For Cloud SQL volumes, contains the specific instances that should be mounted. Visit https://cloud.google.com/sql/docs/mysql/connect-run for more information on how to connect Cloud SQL and Cloud Run.
  /// Structure is documented below.
  final pulumi.Input<JobTemplateTemplateVolumeCloudSqlInstance?>?
  cloudSqlInstance,

  /// Ephemeral storage used as a shared volume.
  /// Structure is documented below.
  final pulumi.Input<JobTemplateTemplateVolumeEmptyDir?>? emptyDir,

  /// Cloud Storage bucket mounted as a volume using GCSFuse.
  /// Structure is documented below.
  final pulumi.Input<JobTemplateTemplateVolumeGcs?>? gcs,

  /// Volume's name.
  required final pulumi.Input<String> name,

  /// NFS share mounted as a volume.
  /// Structure is documented below.
  final pulumi.Input<JobTemplateTemplateVolumeNfs?>? nfs,

  /// Secret represents a secret that should populate this volume. More info: https://kubernetes.io/docs/concepts/storage/volumes#secret
  /// Structure is documented below.
  final pulumi.Input<JobTemplateTemplateVolumeSecret?>? secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudSqlInstance':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateTemplateVolumeCloudSqlInstance,
            Map<String, dynamic>
          >(cloudSqlInstance, (value) => value.toMap()),
      'emptyDir':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateTemplateVolumeEmptyDir,
            Map<String, dynamic>
          >(emptyDir, (value) => value.toMap()),
      'gcs':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateTemplateVolumeGcs,
            Map<String, dynamic>
          >(gcs, (value) => value.toMap()),
      'name': name,
      'nfs':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateTemplateVolumeNfs,
            Map<String, dynamic>
          >(nfs, (value) => value.toMap()),
      'secret':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateTemplateVolumeSecret,
            Map<String, dynamic>
          >(secret, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudSqlInstance: pulumi.decodeOptionalObjectInput(
        map['cloudSqlInstance'],
        JobTemplateTemplateVolumeCloudSqlInstance.fromMap,
      ),
      emptyDir: pulumi.decodeOptionalObjectInput(
        map['emptyDir'],
        JobTemplateTemplateVolumeEmptyDir.fromMap,
      ),
      gcs: pulumi.decodeOptionalObjectInput(
        map['gcs'],
        JobTemplateTemplateVolumeGcs.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nfs: pulumi.decodeOptionalObjectInput(
        map['nfs'],
        JobTemplateTemplateVolumeNfs.fromMap,
      ),
      secret: pulumi.decodeOptionalObjectInput(
        map['secret'],
        JobTemplateTemplateVolumeSecret.fromMap,
      ),
    );
  }
}
