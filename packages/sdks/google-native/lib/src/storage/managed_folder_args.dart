// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_v1_managed_folder_args_doc}
/// The set of arguments for ManagedFolder.
/// {@endtemplate}
/// {@macro pulumi_storage_v1_managed_folder_args_doc}
class const ManagedFolderArgs({
  /// The name of the bucket containing this managed folder.
  required final pulumi.Input<String> bucket,

  /// The creation time of the managed folder in RFC 3339 format.
  final pulumi.Input<String?>? createTime,

  /// The ID of the managed folder, including the bucket name and managed folder name.
  final pulumi.Input<String?>? id,

  /// The kind of item this is. For managed folders, this is always storage#managedFolder.
  final pulumi.Input<String?>? kind,

  /// The version of the metadata for this managed folder. Used for preconditions and for detecting changes in metadata.
  final pulumi.Input<String?>? metageneration,

  /// The name of the managed folder. Required if not specified by URL parameter.
  final pulumi.Input<String?>? name,

  /// The link to this managed folder.
  final pulumi.Input<String?>? selfLink,

  /// The last update time of the managed folder metadata in RFC 3339 format.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'createTime': ?createTime,
      'id': ?id,
      'kind': ?kind,
      'metageneration': ?metageneration,
      'name': ?name,
      'selfLink': ?selfLink,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      metageneration: pulumi.decodeOptionalInput(
        map['metageneration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
