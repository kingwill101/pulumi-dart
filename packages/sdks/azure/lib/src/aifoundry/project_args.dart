// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_identity.dart';

/// {@template pulumi_aifoundry_project_project_args_doc}
/// The set of arguments for Project.
/// {@endtemplate}
/// {@macro pulumi_aifoundry_project_project_args_doc}
class const ProjectArgs({
  /// The AI Foundry ID under which this Project should be created. Changing this forces a new AI Foundry Project to be created.
  required final pulumi.Input<String> aiServicesHubId,

  /// The description of this AI Foundry Project.
  final pulumi.Input<String?>? description,

  /// The display name of this AI Foundry Project.
  final pulumi.Input<String?>? friendlyName,

  /// Whether High Business Impact (HBI) should be enabled or not. Enabling this setting will reduce diagnostic data collected by the service. Changing this forces a new AI Foundry Project to be created. Defaults to `false`.
  final pulumi.Input<bool?>? highBusinessImpactEnabled,

  /// A `identity` block as defined below.
  final pulumi.Input<ProjectIdentity?>? identity,

  /// The Azure Region where the AI Foundry Project should exist. Changing this forces a new AI Foundry Project to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this AI Foundry Project. Changing this forces a new AI Foundry Project to be created.
  final pulumi.Input<String?>? name,

  /// The user assigned identity ID that represents the AI Foundry Hub identity. This must be set when enabling encryption with a user assigned identity.
  final pulumi.Input<String?>? primaryUserAssignedIdentity,

  /// A mapping of tags which should be assigned to the AI Foundry Project.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiServicesHubId': aiServicesHubId,
      'description': ?description,
      'friendlyName': ?friendlyName,
      'highBusinessImpactEnabled': ?highBusinessImpactEnabled,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'primaryUserAssignedIdentity': ?primaryUserAssignedIdentity,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aiServicesHubId: pulumi.decodeInput(
        map['aiServicesHubId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      highBusinessImpactEnabled: pulumi.decodeOptionalInput(
        map['highBusinessImpactEnabled'],
        pulumi.decodeBool,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ProjectIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primaryUserAssignedIdentity: pulumi.decodeOptionalInput(
        map['primaryUserAssignedIdentity'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
