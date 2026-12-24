// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'change_stream_collection_group_scope.dart';

/// Input properties used for looking up and filtering ChangeStream resources.
class const ChangeStreamState({
  /// Tracks changes for a specific collection group.
  /// Structure is documented below.
  final pulumi.Input<ChangeStreamCollectionGroupScope?>? collectionGroupScope,

  /// The creation timestamp of the change stream.
  final pulumi.Input<String?>? createTime,

  /// The Firestore database ID. Defaults to `"(default)"`.
  final pulumi.Input<String?>? database,

  /// Tracks changes across all collections in the database.
  final pulumi.Input<Map<String, dynamic>?>? databaseScope,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Output only. This checksum is computed by the server based on the value of other fields,
  /// and may be sent on delete request to ensure the client has an
  /// up-to-date value before proceeding.
  final pulumi.Input<String?>? etag,

  /// The ID to use for the change stream, which will become the final component
  /// of the change stream's resource name.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The duration for which change stream data is retained.
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "86400s".
  final pulumi.Input<String?>? retentionPeriod,

  /// The time the Change Stream started recording events.
  final pulumi.Input<String?>? startTime,

  /// The last update timestamp of the change stream.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionGroupScope':
          ?pulumi.Input.mapOptionalInputValue<
            ChangeStreamCollectionGroupScope,
            Map<String, dynamic>
          >(collectionGroupScope, (value) => value.toMap()),
      'createTime': ?createTime,
      'database': ?database,
      'databaseScope': ?databaseScope,
      'deletionPolicy': ?deletionPolicy,
      'etag': ?etag,
      'name': ?name,
      'project': ?project,
      'retentionPeriod': ?retentionPeriod,
      'startTime': ?startTime,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionGroupScope: pulumi.decodeOptionalObjectInput(
        map['collectionGroupScope'],
        ChangeStreamCollectionGroupScope.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      databaseScope: pulumi.decodeOptionalInput(
        map['databaseScope'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      retentionPeriod: pulumi.decodeOptionalInput(
        map['retentionPeriod'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
