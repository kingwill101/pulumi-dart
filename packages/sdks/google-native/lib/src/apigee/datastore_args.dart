// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_datastore_config.dart';

/// {@template pulumi_apigee_v1_datastore_args_doc}
/// The set of arguments for Datastore.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_datastore_args_doc}
class const DatastoreArgs({
  /// Datastore Configurations.
  final pulumi.Input<GoogleCloudApigeeV1DatastoreConfig?>? datastoreConfig,

  /// Display name in UI
  required final pulumi.Input<String> displayName,
  required final pulumi.Input<String> organizationId,

  /// Destination storage type. Supported types `gcs` or `bigquery`.
  final pulumi.Input<String?>? targetType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datastoreConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudApigeeV1DatastoreConfig,
            Map<String, dynamic>
          >(datastoreConfig, (value) => value.toMap()),
      'displayName': displayName,
      'organizationId': organizationId,
      'targetType': ?targetType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datastoreConfig: pulumi.decodeOptionalObjectInput(
        map['datastoreConfig'],
        GoogleCloudApigeeV1DatastoreConfig.fromMap,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      targetType: pulumi.decodeOptionalInput(
        map['targetType'],
        pulumi.decodeString,
      ),
    );
  }
}
