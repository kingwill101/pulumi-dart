// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'chat_model_deployment_properties.dart';

/// {@template pulumi_discovery_chat_model_deployment_args_doc}
/// The set of arguments for ChatModelDeployment.
/// {@endtemplate}
/// {@macro pulumi_discovery_chat_model_deployment_args_doc}
class const ChatModelDeploymentArgs({
  /// The name of the ChatModelDeployment
  final pulumi.Input<String?>? chatModelDeploymentName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The resource-specific properties for this resource.
  final pulumi.Input<ChatModelDeploymentProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the Workspace
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chatModelDeploymentName': ?chatModelDeploymentName,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ChatModelDeploymentProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chatModelDeploymentName: pulumi.decodeOptionalInput(
        map['chatModelDeploymentName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ChatModelDeploymentProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
