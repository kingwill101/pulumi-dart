// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'modeling_resource_properties.dart';

/// {@template pulumi_recommendationsservice_modeling_args_doc}
/// The set of arguments for Modeling.
/// {@endtemplate}
/// {@macro pulumi_recommendationsservice_modeling_args_doc}
class const ModelingArgs({
  /// The name of the RecommendationsService Account resource.
  required final pulumi.Input<String> accountName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the Modeling resource.
  final pulumi.Input<String?>? modelingName,

  /// Modeling resource properties.
  final pulumi.Input<ModelingResourceProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'location': ?location,
      'modelingName': ?modelingName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ModelingResourceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      modelingName: pulumi.decodeOptionalInput(
        map['modelingName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ModelingResourceProperties.fromMap,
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
