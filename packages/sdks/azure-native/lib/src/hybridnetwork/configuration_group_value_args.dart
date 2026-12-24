// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridnetwork_configuration_group_value_args_doc}
/// The set of arguments for ConfigurationGroupValue.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_configuration_group_value_args_doc}
class const ConfigurationGroupValueArgs({
  /// The name of the configuration group value.
  final pulumi.Input<String?>? configurationGroupValueName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Hybrid configuration group value properties.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationGroupValueName': ?configurationGroupValueName,
      'location': ?location,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationGroupValueName: pulumi.decodeOptionalInput(
        map['configurationGroupValueName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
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
