// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assembly_properties.dart';

/// {@template pulumi_logic_integration_account_assembly_args_doc}
/// The set of arguments for IntegrationAccountAssembly.
/// {@endtemplate}
/// {@macro pulumi_logic_integration_account_assembly_args_doc}
class const IntegrationAccountAssemblyArgs({
  /// The assembly artifact name.
  final pulumi.Input<String?>? assemblyArtifactName,

  /// The integration account name.
  required final pulumi.Input<String> integrationAccountName,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// The assembly properties.
  required final pulumi.Input<AssemblyProperties> properties,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assemblyArtifactName': ?assemblyArtifactName,
      'integrationAccountName': integrationAccountName,
      'location': ?location,
      'properties':
          pulumi.Input.mapInputValue<AssemblyProperties, Map<String, dynamic>>(
            properties,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assemblyArtifactName: pulumi.decodeOptionalInput(
        map['assemblyArtifactName'],
        pulumi.decodeString,
      ),
      integrationAccountName: pulumi.decodeInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        AssemblyProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
