// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_aiintegration_properties.dart';

/// {@template pulumi_elastic_open_aiargs_doc}
/// The set of arguments for OpenAI.
/// {@endtemplate}
/// {@macro pulumi_elastic_open_aiargs_doc}
class const OpenAIArgs({
  /// OpenAI Integration name
  final pulumi.Input<String?>? integrationName,

  /// Monitor resource name
  required final pulumi.Input<String> monitorName,

  /// Open AI Integration details.
  final pulumi.Input<OpenAIIntegrationProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'integrationName': ?integrationName,
      'monitorName': monitorName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            OpenAIIntegrationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      integrationName: pulumi.decodeOptionalInput(
        map['integrationName'],
        pulumi.decodeString,
      ),
      monitorName: pulumi.decodeInput(map['monitorName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        OpenAIIntegrationProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
