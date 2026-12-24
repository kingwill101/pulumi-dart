// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSnippetsListResult({
  /// The timestamp of when the snippet was created.
  required final pulumi.Input<String> createdOn,

  /// The timestamp of when the snippet was last modified.
  required final pulumi.Input<String> modifiedOn,

  /// The identifying name of the snippet.
  required final pulumi.Input<String> snippetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': createdOn,
      'modifiedOn': modifiedOn,
      'snippetName': snippetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      snippetName: pulumi.decodeInput(map['snippetName'], pulumi.decodeString),
    );
  }
}
