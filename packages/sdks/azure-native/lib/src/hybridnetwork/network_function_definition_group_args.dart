// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_function_definition_group_properties_format.dart';

/// {@template pulumi_hybridnetwork_network_function_definition_group_args_doc}
/// The set of arguments for NetworkFunctionDefinitionGroup.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_network_function_definition_group_args_doc}
class const NetworkFunctionDefinitionGroupArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the network function definition group.
  final pulumi.Input<String?>? networkFunctionDefinitionGroupName,

  /// Network function definition group properties.
  final pulumi.Input<NetworkFunctionDefinitionGroupPropertiesFormat?>?
  properties,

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
      'networkFunctionDefinitionGroupName': ?networkFunctionDefinitionGroupName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkFunctionDefinitionGroupPropertiesFormat,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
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
      networkFunctionDefinitionGroupName: pulumi.decodeOptionalInput(
        map['networkFunctionDefinitionGroupName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        NetworkFunctionDefinitionGroupPropertiesFormat.fromMap,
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
