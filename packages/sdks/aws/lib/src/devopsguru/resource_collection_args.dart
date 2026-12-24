// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_collection_cloudformation.dart';
import 'resource_collection_tags.dart';

/// {@template pulumi_devopsguru_resource_collection_resource_collection_args_doc}
/// The set of arguments for ResourceCollection.
/// {@endtemplate}
/// {@macro pulumi_devopsguru_resource_collection_resource_collection_args_doc}
class const ResourceCollectionArgs({
  /// A collection of AWS CloudFormation stacks. See `cloudformation` below for additional details.
  final pulumi.Input<ResourceCollectionCloudformation?>? cloudformation,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// AWS tags used to filter the resources in the resource collection. See `tags` below for additional details.
  final pulumi.Input<ResourceCollectionTags?>? tags,

  /// Type of AWS resource collection to create. Valid values are `AWS_CLOUD_FORMATION`, `AWS_SERVICE`, and `AWS_TAGS`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudformation':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceCollectionCloudformation,
            Map<String, dynamic>
          >(cloudformation, (value) => value.toMap()),
      'region': ?region,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceCollectionTags,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudformation: pulumi.decodeOptionalObjectInput(
        map['cloudformation'],
        ResourceCollectionCloudformation.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        ResourceCollectionTags.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
