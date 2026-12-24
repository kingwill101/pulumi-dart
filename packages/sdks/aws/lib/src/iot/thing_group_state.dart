// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'thing_group_metadata.dart';
import 'thing_group_properties.dart';

/// Input properties used for looking up and filtering ThingGroup resources.
class const ThingGroupState({
  /// The ARN of the Thing Group.
  final pulumi.Input<String?>? arn,
  final pulumi.Input<List<ThingGroupMetadata>?>? metadatas,

  /// The name of the Thing Group.
  final pulumi.Input<String?>? name,

  /// The name of the parent Thing Group.
  final pulumi.Input<String?>? parentGroupName,

  /// The Thing Group properties. Defined below.
  final pulumi.Input<ThingGroupProperties?>? properties,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value mapping of resource tags
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The current version of the Thing Group record in the registry.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'metadatas':
          ?pulumi.Input.mapOptionalInputValue<
            List<ThingGroupMetadata>,
            List<Map<String, dynamic>>
          >(
            metadatas,
            (value) =>
                pulumi.Input.encodeList<
                  ThingGroupMetadata,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'parentGroupName': ?parentGroupName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ThingGroupProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      metadatas: pulumi.decodeOptionalInput(
        map['metadatas'],
        (value) => pulumi.decodeObjectList(value, ThingGroupMetadata.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parentGroupName: pulumi.decodeOptionalInput(
        map['parentGroupName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ThingGroupProperties.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
