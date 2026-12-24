// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_template_volume_cloud_sql_instance.dart';
import 'get_service_template_volume_empty_dir.dart';
import 'get_service_template_volume_gc.dart';
import 'get_service_template_volume_nf.dart';
import 'get_service_template_volume_secret.dart';

class const GetServiceTemplateVolume({
  /// For Cloud SQL volumes, contains the specific instances that should be mounted. Visit https://cloud.google.com/sql/docs/mysql/connect-run for more information on how to connect Cloud SQL and Cloud Run.
  required final pulumi.Input<List<GetServiceTemplateVolumeCloudSqlInstance>>
  cloudSqlInstances,

  /// Ephemeral storage used as a shared volume.
  required final pulumi.Input<List<GetServiceTemplateVolumeEmptyDir>> emptyDirs,

  /// Cloud Storage bucket mounted as a volume using GCSFuse. This feature is only supported in the gen2 execution environment.
  required final pulumi.Input<List<GetServiceTemplateVolumeGc>> gcs,

  /// The name of the Cloud Run v2 Service.
  required final pulumi.Input<String> name,

  /// Represents an NFS mount.
  required final pulumi.Input<List<GetServiceTemplateVolumeNf>> nfs,

  /// Secret represents a secret that should populate this volume. More info: https://kubernetes.io/docs/concepts/storage/volumes#secret
  required final pulumi.Input<List<GetServiceTemplateVolumeSecret>> secrets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudSqlInstances':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateVolumeCloudSqlInstance>,
            List<Map<String, dynamic>>
          >(
            cloudSqlInstances,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateVolumeCloudSqlInstance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'emptyDirs':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateVolumeEmptyDir>,
            List<Map<String, dynamic>>
          >(
            emptyDirs,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateVolumeEmptyDir,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gcs':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateVolumeGc>,
            List<Map<String, dynamic>>
          >(
            gcs,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateVolumeGc,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'nfs':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateVolumeNf>,
            List<Map<String, dynamic>>
          >(
            nfs,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateVolumeNf,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secrets':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateVolumeSecret>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateVolumeSecret,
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
          GetServiceTemplateVolumeCloudSqlInstance.fromMap,
        ),
      ),
      emptyDirs: pulumi.decodeInput(
        map['emptyDirs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateVolumeEmptyDir.fromMap,
        ),
      ),
      gcs: pulumi.decodeInput(
        map['gcs'],
        (value) =>
            pulumi.decodeObjectList(value, GetServiceTemplateVolumeGc.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nfs: pulumi.decodeInput(
        map['nfs'],
        (value) =>
            pulumi.decodeObjectList(value, GetServiceTemplateVolumeNf.fromMap),
      ),
      secrets: pulumi.decodeInput(
        map['secrets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateVolumeSecret.fromMap,
        ),
      ),
    );
  }
}
