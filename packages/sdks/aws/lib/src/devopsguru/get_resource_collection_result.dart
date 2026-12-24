// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resource_collection_cloudformation.dart';
import 'get_resource_collection_tag.dart';

/// Result data returned by getResourceCollection.
class const GetResourceCollectionResult({
  /// A collection of AWS CloudFormation stacks. See `cloudformation` below for additional details.
  final List<GetResourceCollectionCloudformation>? cloudformations,

  /// Type of AWS resource collection to create (same value as `type`).
  final String? id,
  final String? region,

  /// AWS tags used to filter the resources in the resource collection. See `tags` below for additional details.
  final List<GetResourceCollectionTag>? tags,
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudformations': ?switch (cloudformations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResourceCollectionCloudformation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'region': ?region,
      'tags': ?switch (tags) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResourceCollectionTag,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudformations: pulumi.decodeOptional(
        map['cloudformations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResourceCollectionCloudformation.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) =>
            pulumi.decodeObjectList(value, GetResourceCollectionTag.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
