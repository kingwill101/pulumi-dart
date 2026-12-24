// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_v1_get_bucket_args_doc}
/// Arguments for getBucket.
/// {@endtemplate}
/// {@macro pulumi_storage_v1_get_bucket_args_doc}
class const GetBucketArgs({
  required final pulumi.Input<String> bucket,
  final pulumi.Input<String?>? ifMetagenerationMatch,
  final pulumi.Input<String?>? ifMetagenerationNotMatch,
  final pulumi.Input<String?>? projection,
  final pulumi.Input<String?>? userProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'ifMetagenerationMatch': ?ifMetagenerationMatch,
      'ifMetagenerationNotMatch': ?ifMetagenerationNotMatch,
      'projection': ?projection,
      'userProject': ?userProject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      ifMetagenerationMatch: pulumi.decodeOptionalInput(
        map['ifMetagenerationMatch'],
        pulumi.decodeString,
      ),
      ifMetagenerationNotMatch: pulumi.decodeOptionalInput(
        map['ifMetagenerationNotMatch'],
        pulumi.decodeString,
      ),
      projection: pulumi.decodeOptionalInput(
        map['projection'],
        pulumi.decodeString,
      ),
      userProject: pulumi.decodeOptionalInput(
        map['userProject'],
        pulumi.decodeString,
      ),
    );
  }
}
