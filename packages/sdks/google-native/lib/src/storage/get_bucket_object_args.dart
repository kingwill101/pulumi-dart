// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_v1_get_bucket_object_args_doc}
/// Arguments for getBucketObject.
/// {@endtemplate}
/// {@macro pulumi_storage_v1_get_bucket_object_args_doc}
class const GetBucketObjectArgs({
  required final pulumi.Input<String> bucket,
  final pulumi.Input<String?>? generation,
  final pulumi.Input<String?>? ifGenerationMatch,
  final pulumi.Input<String?>? ifGenerationNotMatch,
  final pulumi.Input<String?>? ifMetagenerationMatch,
  final pulumi.Input<String?>? ifMetagenerationNotMatch,
  required final pulumi.Input<String> object_,
  final pulumi.Input<String?>? projection,
  final pulumi.Input<bool?>? softDeleted,
  final pulumi.Input<String?>? userProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'generation': ?generation,
      'ifGenerationMatch': ?ifGenerationMatch,
      'ifGenerationNotMatch': ?ifGenerationNotMatch,
      'ifMetagenerationMatch': ?ifMetagenerationMatch,
      'ifMetagenerationNotMatch': ?ifMetagenerationNotMatch,
      'object': object_,
      'projection': ?projection,
      'softDeleted': ?softDeleted,
      'userProject': ?userProject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      generation: pulumi.decodeOptionalInput(
        map['generation'],
        pulumi.decodeString,
      ),
      ifGenerationMatch: pulumi.decodeOptionalInput(
        map['ifGenerationMatch'],
        pulumi.decodeString,
      ),
      ifGenerationNotMatch: pulumi.decodeOptionalInput(
        map['ifGenerationNotMatch'],
        pulumi.decodeString,
      ),
      ifMetagenerationMatch: pulumi.decodeOptionalInput(
        map['ifMetagenerationMatch'],
        pulumi.decodeString,
      ),
      ifMetagenerationNotMatch: pulumi.decodeOptionalInput(
        map['ifMetagenerationNotMatch'],
        pulumi.decodeString,
      ),
      object_: pulumi.decodeInput(map['object'], pulumi.decodeString),
      projection: pulumi.decodeOptionalInput(
        map['projection'],
        pulumi.decodeString,
      ),
      softDeleted: pulumi.decodeOptionalInput(
        map['softDeleted'],
        pulumi.decodeBool,
      ),
      userProject: pulumi.decodeOptionalInput(
        map['userProject'],
        pulumi.decodeString,
      ),
    );
  }
}
