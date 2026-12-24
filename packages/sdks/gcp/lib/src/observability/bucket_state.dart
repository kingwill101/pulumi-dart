// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_cmek_settings.dart';

/// Input properties used for looking up and filtering Bucket resources.
class const BucketState({
  /// A client-assigned identifier for the bucket.
  final pulumi.Input<String?>? bucketId,

  /// Settings for configuring CMEK for a bucket.
  /// Structure is documented below.
  final pulumi.Input<BucketCmekSettings?>? cmekSettings,

  /// Output only. Create timestamp.
  final pulumi.Input<String?>? createTime,

  /// Output only. Delete timestamp.
  final pulumi.Input<String?>? deleteTime,

  /// Description of the bucket.
  final pulumi.Input<String?>? description,

  /// User friendly display name.
  final pulumi.Input<String?>? displayName,

  /// The location of the bucket.
  final pulumi.Input<String?>? location,

  /// Identifier. Name of the bucket. The format is: projects/[PROJECT_ID]/locations/[LOCATION]/buckets/[BUCKET_ID]
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Output only. Timestamp when the bucket in soft-deleted state is purged.
  final pulumi.Input<String?>? purgeTime,

  /// Output only. Update timestamp.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketId': ?bucketId,
      'cmekSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BucketCmekSettings,
            Map<String, dynamic>
          >(cmekSettings, (value) => value.toMap()),
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'description': ?description,
      'displayName': ?displayName,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'purgeTime': ?purgeTime,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketId: pulumi.decodeOptionalInput(
        map['bucketId'],
        pulumi.decodeString,
      ),
      cmekSettings: pulumi.decodeOptionalObjectInput(
        map['cmekSettings'],
        BucketCmekSettings.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deleteTime: pulumi.decodeOptionalInput(
        map['deleteTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      purgeTime: pulumi.decodeOptionalInput(
        map['purgeTime'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
