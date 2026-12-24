// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_run_v2_cloud_sql_instance_response.dart';
import 'google_cloud_run_v2_empty_dir_volume_source_response.dart';
import 'google_cloud_run_v2_secret_volume_source_response.dart';

/// Volume represents a named volume in a container.
class const GoogleCloudRunV2VolumeResponse({
  /// For Cloud SQL volumes, contains the specific instances that should be mounted. Visit https://cloud.google.com/sql/docs/mysql/connect-run for more information on how to connect Cloud SQL and Cloud Run.
  required final pulumi.Input<GoogleCloudRunV2CloudSqlInstanceResponse>
  cloudSqlInstance,

  /// Ephemeral storage used as a shared volume.
  required final pulumi.Input<GoogleCloudRunV2EmptyDirVolumeSourceResponse>
  emptyDir,

  /// Volume's name.
  required final pulumi.Input<String> name,

  /// Secret represents a secret that should populate this volume.
  required final pulumi.Input<GoogleCloudRunV2SecretVolumeSourceResponse>
  secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudSqlInstance':
          pulumi.Input.mapInputValue<
            GoogleCloudRunV2CloudSqlInstanceResponse,
            Map<String, dynamic>
          >(cloudSqlInstance, (value) => value.toMap()),
      'emptyDir':
          pulumi.Input.mapInputValue<
            GoogleCloudRunV2EmptyDirVolumeSourceResponse,
            Map<String, dynamic>
          >(emptyDir, (value) => value.toMap()),
      'name': name,
      'secret':
          pulumi.Input.mapInputValue<
            GoogleCloudRunV2SecretVolumeSourceResponse,
            Map<String, dynamic>
          >(secret, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudSqlInstance: pulumi.decodeObjectInput(
        map['cloudSqlInstance'],
        GoogleCloudRunV2CloudSqlInstanceResponse.fromMap,
      ),
      emptyDir: pulumi.decodeObjectInput(
        map['emptyDir'],
        GoogleCloudRunV2EmptyDirVolumeSourceResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secret: pulumi.decodeObjectInput(
        map['secret'],
        GoogleCloudRunV2SecretVolumeSourceResponse.fromMap,
      ),
    );
  }
}
