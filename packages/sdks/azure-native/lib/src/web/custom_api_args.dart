// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_api_properties_definition.dart';

/// {@template pulumi_web_custom_api_args_doc}
/// The set of arguments for CustomApi.
/// {@endtemplate}
/// {@macro pulumi_web_custom_api_args_doc}
class const CustomApiArgs({
  /// API name
  final pulumi.Input<String?>? apiName,

  /// Resource location
  final pulumi.Input<String?>? location,

  /// Custom API properties
  final pulumi.Input<CustomApiPropertiesDefinition?>? properties,

  /// The resource group
  required final pulumi.Input<String> resourceGroupName,

  /// Subscription Id
  final pulumi.Input<String?>? subscriptionId,

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiName': ?apiName,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            CustomApiPropertiesDefinition,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'subscriptionId': ?subscriptionId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiName: pulumi.decodeOptionalInput(map['apiName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        CustomApiPropertiesDefinition.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
