// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_account_map_properties_parameters_schema.dart';

/// {@template pulumi_logic_integration_account_map_args_doc}
/// The set of arguments for IntegrationAccountMap.
/// {@endtemplate}
/// {@macro pulumi_logic_integration_account_map_args_doc}
class const IntegrationAccountMapArgs({
  /// The content.
  final pulumi.Input<String?>? content,

  /// The content type.
  final pulumi.Input<String?>? contentType,

  /// The integration account name.
  required final pulumi.Input<String> integrationAccountName,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// The integration account map name.
  final pulumi.Input<String?>? mapName,

  /// The map type.
  required final pulumi.Input<dynamic> mapType,

  /// The metadata.
  final pulumi.Input<dynamic>? metadata,

  /// The parameters schema of integration account map.
  final pulumi.Input<IntegrationAccountMapPropertiesParametersSchema?>?
  parametersSchema,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'contentType': ?contentType,
      'integrationAccountName': integrationAccountName,
      'location': ?location,
      'mapName': ?mapName,
      'mapType': mapType,
      'metadata': ?metadata,
      'parametersSchema':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationAccountMapPropertiesParametersSchema,
            Map<String, dynamic>
          >(parametersSchema, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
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
      mapName: pulumi.decodeOptionalInput(map['mapName'], pulumi.decodeString),
      mapType: pulumi.decodeInput(map['mapType'], (value) => value),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      parametersSchema: pulumi.decodeOptionalObjectInput(
        map['parametersSchema'],
        IntegrationAccountMapPropertiesParametersSchema.fromMap,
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
