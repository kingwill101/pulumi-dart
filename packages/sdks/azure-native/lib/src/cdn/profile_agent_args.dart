// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_reference.dart';

/// {@template pulumi_cdn_profile_agent_args_doc}
/// The set of arguments for ProfileAgent.
/// {@endtemplate}
/// {@macro pulumi_cdn_profile_agent_args_doc}
class const ProfileAgentArgs({
  /// Name of the web agent association.
  final pulumi.Input<String?>? agentName,

  /// List of custom domains associated with this agent link.
  required final pulumi.Input<List<ResourceReference>> customDomains,

  /// Name of the Azure Front Door Standard or Azure Front Door Premium or CDN profile which is unique within the resource group.
  required final pulumi.Input<String> profileName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Reference to the web agent resource.
  required final pulumi.Input<ResourceReference> webAgent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentName': ?agentName,
      'customDomains':
          pulumi.Input.mapInputValue<
            List<ResourceReference>,
            List<Map<String, dynamic>>
          >(
            customDomains,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
      'webAgent':
          pulumi.Input.mapInputValue<ResourceReference, Map<String, dynamic>>(
            webAgent,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentName: pulumi.decodeOptionalInput(
        map['agentName'],
        pulumi.decodeString,
      ),
      customDomains: pulumi.decodeInput(
        map['customDomains'],
        (value) => pulumi.decodeObjectList(value, ResourceReference.fromMap),
      ),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      webAgent: pulumi.decodeObjectInput(
        map['webAgent'],
        ResourceReference.fromMap,
      ),
    );
  }
}
