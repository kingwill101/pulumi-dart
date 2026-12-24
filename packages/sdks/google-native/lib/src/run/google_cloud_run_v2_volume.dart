// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_run_v2_cloud_sql_instance.dart';
import 'google_cloud_run_v2_empty_dir_volume_source.dart';
import 'google_cloud_run_v2_secret_volume_source.dart';

/// Volume represents a named volume in a container.
class const GoogleCloudRunV2Volume({
  /// For Cloud SQL volumes, contains the specific instances that should be mounted. Visit https://cloud.google.com/sql/docs/mysql/connect-run for more information on how to connect Cloud SQL and Cloud Run.
  final pulumi.Input<GoogleCloudRunV2CloudSqlInstance?>? cloudSqlInstance,

  /// Ephemeral storage used as a shared volume.
  final pulumi.Input<GoogleCloudRunV2EmptyDirVolumeSource?>? emptyDir,

  /// Volume's name.
  required final pulumi.Input<String> name,

  /// Secret represents a secret that should populate this volume.
  final pulumi.Input<GoogleCloudRunV2SecretVolumeSource?>? secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudSqlInstance':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRunV2CloudSqlInstance,
            Map<String, dynamic>
          >(cloudSqlInstance, (value) => value.toMap()),
      'emptyDir':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRunV2EmptyDirVolumeSource,
            Map<String, dynamic>
          >(emptyDir, (value) => value.toMap()),
      'name': name,
      'secret':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRunV2SecretVolumeSource,
            Map<String, dynamic>
          >(secret, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudSqlInstance: pulumi.decodeOptionalObjectInput(
        map['cloudSqlInstance'],
        GoogleCloudRunV2CloudSqlInstance.fromMap,
      ),
      emptyDir: pulumi.decodeOptionalObjectInput(
        map['emptyDir'],
        GoogleCloudRunV2EmptyDirVolumeSource.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secret: pulumi.decodeOptionalObjectInput(
        map['secret'],
        GoogleCloudRunV2SecretVolumeSource.fromMap,
      ),
    );
  }
}
