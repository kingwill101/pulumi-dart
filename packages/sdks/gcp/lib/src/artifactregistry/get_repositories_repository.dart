// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRepositoriesRepository({
  /// The time when the repository was created.
  required final pulumi.Input<String> createTime,

  /// The user-provided description of the repository.
  required final pulumi.Input<String> description,

  /// The format of packages that are stored in the repository. Supported formats can be found [here](https://cloud.google.com/artifact-registry/docs/supported-formats).
  required final pulumi.Input<String> format,

  /// An identifier for the resource with format `projects/{{project}}/locations/{{location}}/repositories/{{repository_id}}`
  required final pulumi.Input<String> id,

  /// The last part of the repository name, for example: `"repo1"`
  required final pulumi.Input<String> repositoryId,

  /// The time when the repository was last updated.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'description': description,
      'format': format,
      'id': id,
      'repositoryId': repositoryId,
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      repositoryId: pulumi.decodeInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
