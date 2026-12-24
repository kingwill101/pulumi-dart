// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNotebookWorkspace.
class const GetNotebookWorkspaceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The unique resource identifier of the database account.
  final String? id,

  /// The name of the database account.
  final String? name,

  /// Specifies the endpoint of Notebook server.
  final String? notebookServerEndpoint,

  /// Status of the notebook workspace. Possible values are: Creating, Online, Deleting, Failed, Updating.
  final String? status,

  /// The type of Azure resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'notebookServerEndpoint': ?notebookServerEndpoint,
      'status': ?status,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notebookServerEndpoint: pulumi.decodeOptional(
        map['notebookServerEndpoint'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
