// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_cmek_settings.dart';

/// {@template pulumi_observability_bucket_bucket_args_doc}
/// The set of arguments for Bucket.
/// {@endtemplate}
/// {@macro pulumi_observability_bucket_bucket_args_doc}
class const BucketArgs({
  /// A client-assigned identifier for the bucket.
  required final pulumi.Input<String> bucketId,

  /// Settings for configuring CMEK for a bucket.
  /// Structure is documented below.
  final pulumi.Input<BucketCmekSettings?>? cmekSettings,

  /// Description of the bucket.
  final pulumi.Input<String?>? description,

  /// User friendly display name.
  final pulumi.Input<String?>? displayName,

  /// The location of the bucket.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketId': bucketId,
      'cmekSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BucketCmekSettings,
            Map<String, dynamic>
          >(cmekSettings, (value) => value.toMap()),
      'description': ?description,
      'displayName': ?displayName,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketId: pulumi.decodeInput(map['bucketId'], pulumi.decodeString),
      cmekSettings: pulumi.decodeOptionalObjectInput(
        map['cmekSettings'],
        BucketCmekSettings.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
