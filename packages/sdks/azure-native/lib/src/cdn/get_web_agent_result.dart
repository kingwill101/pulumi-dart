// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_path_response.dart';
import 'resource_reference_response.dart';
import 'system_data_response.dart';

/// Result data returned by getWebAgent.
class const GetWebAgentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Optional textual description of the agent.
  final String? description,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// List of paths associated with the web agent.
  final List<AgentPathResponse>? paths,

  /// References to agent links in CDN profiles.
  final List<ResourceReferenceResponse>? profileAgentLinks,

  /// Provisioning status of the web agent.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// System prompt for the web agent.
  final String? systemPrompt,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'paths': ?switch (paths) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<AgentPathResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'profileAgentLinks': ?switch (profileAgentLinks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ResourceReferenceResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'systemPrompt': ?systemPrompt,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      paths: pulumi.decodeOptional(
        map['paths'],
        (value) => pulumi.decodeObjectList(value, AgentPathResponse.fromMap),
      ),
      profileAgentLinks: pulumi.decodeOptional(
        map['profileAgentLinks'],
        (value) =>
            pulumi.decodeObjectList(value, ResourceReferenceResponse.fromMap),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      systemPrompt: pulumi.decodeOptional(
        map['systemPrompt'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
