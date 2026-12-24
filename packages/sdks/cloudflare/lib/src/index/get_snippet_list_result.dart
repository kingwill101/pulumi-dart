// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSnippetListResult({
  /// Indicates when the snippet was created.
  required final pulumi.Input<String> createdOn,

  /// Identify the snippet.
  required final pulumi.Input<String> id,

  /// Indicates when the snippet was last modified.
  required final pulumi.Input<String> modifiedOn,

  /// Identify the snippet.
  required final pulumi.Input<String> snippetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': createdOn,
      'id': id,
      'modifiedOn': modifiedOn,
      'snippetName': snippetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      snippetName: pulumi.decodeInput(map['snippetName'], pulumi.decodeString),
    );
  }
}
