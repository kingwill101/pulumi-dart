// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_pool_template_volume_cloud_sql_instance.dart';
import 'get_worker_pool_template_volume_empty_dir.dart';
import 'get_worker_pool_template_volume_gc.dart';
import 'get_worker_pool_template_volume_nf.dart';
import 'get_worker_pool_template_volume_secret.dart';

class const GetWorkerPoolTemplateVolume({
  /// For Cloud SQL volumes, contains the specific instances that should be mounted. Visit https://cloud.google.com/sql/docs/mysql/connect-run for more information on how to connect Cloud SQL and Cloud Run.
  required final pulumi.Input<List<GetWorkerPoolTemplateVolumeCloudSqlInstance>>
  cloudSqlInstances,

  /// Ephemeral storage used as a shared volume.
  required final pulumi.Input<List<GetWorkerPoolTemplateVolumeEmptyDir>>
  emptyDirs,

  /// Cloud Storage bucket mounted as a volume using GCSFuse. This feature is only supported in the gen2 execution environment.
  required final pulumi.Input<List<GetWorkerPoolTemplateVolumeGc>> gcs,

  /// The name of the Cloud Run v2 Worker Pool.
  required final pulumi.Input<String> name,

  /// Represents an NFS mount.
  required final pulumi.Input<List<GetWorkerPoolTemplateVolumeNf>> nfs,

  /// Secret represents a secret that should populate this volume. More info: https://kubernetes.io/docs/concepts/storage/volumes#secret
  required final pulumi.Input<List<GetWorkerPoolTemplateVolumeSecret>> secrets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudSqlInstances':
          pulumi.Input.mapInputValue<
            List<GetWorkerPoolTemplateVolumeCloudSqlInstance>,
            List<Map<String, dynamic>>
          >(
            cloudSqlInstances,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPoolTemplateVolumeCloudSqlInstance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'emptyDirs':
          pulumi.Input.mapInputValue<
            List<GetWorkerPoolTemplateVolumeEmptyDir>,
            List<Map<String, dynamic>>
          >(
            emptyDirs,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPoolTemplateVolumeEmptyDir,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gcs':
          pulumi.Input.mapInputValue<
            List<GetWorkerPoolTemplateVolumeGc>,
            List<Map<String, dynamic>>
          >(
            gcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPoolTemplateVolumeGc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'nfs':
          pulumi.Input.mapInputValue<
            List<GetWorkerPoolTemplateVolumeNf>,
            List<Map<String, dynamic>>
          >(
            nfs,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPoolTemplateVolumeNf,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secrets':
          pulumi.Input.mapInputValue<
            List<GetWorkerPoolTemplateVolumeSecret>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPoolTemplateVolumeSecret,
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
          GetWorkerPoolTemplateVolumeCloudSqlInstance.fromMap,
        ),
      ),
      emptyDirs: pulumi.decodeInput(
        map['emptyDirs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPoolTemplateVolumeEmptyDir.fromMap,
        ),
      ),
      gcs: pulumi.decodeInput(
        map['gcs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPoolTemplateVolumeGc.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nfs: pulumi.decodeInput(
        map['nfs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPoolTemplateVolumeNf.fromMap,
        ),
      ),
      secrets: pulumi.decodeInput(
        map['secrets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPoolTemplateVolumeSecret.fromMap,
        ),
      ),
    );
  }
}
