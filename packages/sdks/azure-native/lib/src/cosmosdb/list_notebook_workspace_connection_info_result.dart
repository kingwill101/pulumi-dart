// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listNotebookWorkspaceConnectionInfo.
class const ListNotebookWorkspaceConnectionInfoResult({
  /// Specifies auth token used for connecting to Notebook server (uses token-based auth).
  final String? authToken,

  /// Specifies the endpoint of Notebook server.
  final String? notebookServerEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authToken': ?authToken,
      'notebookServerEndpoint': ?notebookServerEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authToken: pulumi.decodeOptional(map['authToken'], pulumi.decodeString),
      notebookServerEndpoint: pulumi.decodeOptional(
        map['notebookServerEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
