// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cognitiveservices_project_connection_args_doc}
/// The set of arguments for ProjectConnection.
/// {@endtemplate}
/// {@macro pulumi_cognitiveservices_project_connection_args_doc}
class const ProjectConnectionArgs({
  /// The name of Cognitive Services account.
  required final pulumi.Input<String> accountName,

  /// Friendly name of the connection
  final pulumi.Input<String?>? connectionName,

  /// The name of Cognitive Services account's project.
  required final pulumi.Input<String> projectName,

  /// Connection property base schema.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'connectionName': ?connectionName,
      'projectName': projectName,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      connectionName: pulumi.decodeOptionalInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
