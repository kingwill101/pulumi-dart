// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_template_template_volume_cloud_sql_instance.dart';
import 'get_job_template_template_volume_empty_dir.dart';
import 'get_job_template_template_volume_gc.dart';
import 'get_job_template_template_volume_nf.dart';
import 'get_job_template_template_volume_secret.dart';

class const GetJobTemplateTemplateVolume({
  /// For Cloud SQL volumes, contains the specific instances that should be mounted. Visit https://cloud.google.com/sql/docs/mysql/connect-run for more information on how to connect Cloud SQL and Cloud Run.
  required final pulumi.Input<
    List<GetJobTemplateTemplateVolumeCloudSqlInstance>
  >
  cloudSqlInstances,

  /// Ephemeral storage used as a shared volume.
  required final pulumi.Input<List<GetJobTemplateTemplateVolumeEmptyDir>>
  emptyDirs,

  /// Cloud Storage bucket mounted as a volume using GCSFuse.
  required final pulumi.Input<List<GetJobTemplateTemplateVolumeGc>> gcs,

  /// The name of the Cloud Run v2 Job.
  required final pulumi.Input<String> name,

  /// NFS share mounted as a volume.
  required final pulumi.Input<List<GetJobTemplateTemplateVolumeNf>> nfs,

  /// Secret represents a secret that should populate this volume. More info: https://kubernetes.io/docs/concepts/storage/volumes#secret
  required final pulumi.Input<List<GetJobTemplateTemplateVolumeSecret>> secrets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudSqlInstances':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplateVolumeCloudSqlInstance>,
            List<Map<String, dynamic>>
          >(
            cloudSqlInstances,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateVolumeCloudSqlInstance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'emptyDirs':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplateVolumeEmptyDir>,
            List<Map<String, dynamic>>
          >(
            emptyDirs,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateVolumeEmptyDir,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gcs':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplateVolumeGc>,
            List<Map<String, dynamic>>
          >(
            gcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateVolumeGc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'nfs':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplateVolumeNf>,
            List<Map<String, dynamic>>
          >(
            nfs,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateVolumeNf,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secrets':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplateVolumeSecret>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateVolumeSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudSqlInstances: pulumi.decodeInput(
        map['cloudSqlInstances'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobTemplateTemplateVolumeCloudSqlInstance.fromMap,
        ),
      ),
      emptyDirs: pulumi.decodeInput(
        map['emptyDirs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobTemplateTemplateVolumeEmptyDir.fromMap,
        ),
      ),
      gcs: pulumi.decodeInput(
        map['gcs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobTemplateTemplateVolumeGc.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nfs: pulumi.decodeInput(
        map['nfs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobTemplateTemplateVolumeNf.fromMap,
        ),
      ),
      secrets: pulumi.decodeInput(
        map['secrets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobTemplateTemplateVolumeSecret.fromMap,
        ),
      ),
    );
  }
}
