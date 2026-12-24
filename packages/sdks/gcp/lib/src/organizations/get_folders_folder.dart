// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFoldersFolder({
  /// The timestamp of when the folder was created
  required final pulumi.Input<String> createTime,

  /// The timestamp of when the folder was requested to be deleted (if applicable)
  required final pulumi.Input<String> deleteTime,

  /// The display name of the folder
  required final pulumi.Input<String> displayName,

  /// Entity tag identifier of the folder
  required final pulumi.Input<String> etag,

  /// The id of the folder
  required final pulumi.Input<String> name,

  /// The parent id of the folder
  required final pulumi.Input<String> parent,

  /// The lifecycle state of the folder
  required final pulumi.Input<String> state,

  /// The timestamp of when the folder was last modified
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'deleteTime': deleteTime,
      'displayName': displayName,
      'etag': etag,
      'name': name,
      'parent': parent,
      'state': state,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeInput(map['deleteTime'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parent: pulumi.decodeInput(map['parent'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
