// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mesh_spec.dart';

/// Input properties used for looking up and filtering Mesh resources.
class const MeshState({
  /// ARN of the service mesh.
  final pulumi.Input<String?>? arn,

  /// Creation date of the service mesh.
  final pulumi.Input<String?>? createdDate,

  /// Last update date of the service mesh.
  final pulumi.Input<String?>? lastUpdatedDate,

  /// AWS account ID of the service mesh's owner.
  final pulumi.Input<String?>? meshOwner,

  /// Name to use for the service mesh. Must be between 1 and 255 characters in length.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Resource owner's AWS account ID.
  final pulumi.Input<String?>? resourceOwner,

  /// Service mesh specification to apply. See `spec` Block for details.
  final pulumi.Input<MeshSpec?>? spec,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdDate': ?createdDate,
      'lastUpdatedDate': ?lastUpdatedDate,
      'meshOwner': ?meshOwner,
      'name': ?name,
      'region': ?region,
      'resourceOwner': ?resourceOwner,
      'spec':
          ?pulumi.Input.mapOptionalInputValue<MeshSpec, Map<String, dynamic>>(
            spec,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdDate: pulumi.decodeOptionalInput(
        map['createdDate'],
        pulumi.decodeString,
      ),
      lastUpdatedDate: pulumi.decodeOptionalInput(
        map['lastUpdatedDate'],
        pulumi.decodeString,
      ),
      meshOwner: pulumi.decodeOptionalInput(
        map['meshOwner'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceOwner: pulumi.decodeOptionalInput(
        map['resourceOwner'],
        pulumi.decodeString,
      ),
      spec: pulumi.decodeOptionalObjectInput(map['spec'], MeshSpec.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
