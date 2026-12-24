// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridnetwork_network_function_definition_version_args_doc}
/// The set of arguments for NetworkFunctionDefinitionVersion.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_network_function_definition_version_args_doc}
class const NetworkFunctionDefinitionVersionArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the network function definition group.
  required final pulumi.Input<String> networkFunctionDefinitionGroupName,

  /// The name of the network function definition version. The name should conform to the SemVer 2.0.0 specification: https://semver.org/spec/v2.0.0.html.
  final pulumi.Input<String?>? networkFunctionDefinitionVersionName,

  /// Network function definition version properties.
  final pulumi.Input<dynamic>? properties,

  /// The name of the publisher.
  required final pulumi.Input<String> publisherName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'networkFunctionDefinitionGroupName': networkFunctionDefinitionGroupName,
      'networkFunctionDefinitionVersionName':
          ?networkFunctionDefinitionVersionName,
      'properties': ?properties,
      'publisherName': publisherName,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      networkFunctionDefinitionGroupName: pulumi.decodeInput(
        map['networkFunctionDefinitionGroupName'],
        pulumi.decodeString,
      ),
      networkFunctionDefinitionVersionName: pulumi.decodeOptionalInput(
        map['networkFunctionDefinitionVersionName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      publisherName: pulumi.decodeInput(
        map['publisherName'],
        pulumi.decodeString,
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
