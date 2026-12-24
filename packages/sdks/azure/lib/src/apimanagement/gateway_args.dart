// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_location_data.dart';

/// {@template pulumi_apimanagement_gateway_gateway_args_doc}
/// The set of arguments for Gateway.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_gateway_gateway_args_doc}
class const GatewayArgs({
  /// The ID of the API Management Resource in which the gateway will be created. Changing this forces a new API Management Gateway resource to be created.
  required final pulumi.Input<String> apiManagementId,

  /// The description of the API Management Gateway.
  final pulumi.Input<String?>? description,

  /// A `locationData` block as documented below.
  required final pulumi.Input<GatewayLocationData> locationData,

  /// The name which should be used for the API Management Gateway. Changing this forces a new API Management Gateway to be created.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementId': apiManagementId,
      'description': ?description,
      'locationData':
          pulumi.Input.mapInputValue<GatewayLocationData, Map<String, dynamic>>(
            locationData,
            (value) => value.toMap(),
          ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementId: pulumi.decodeInput(
        map['apiManagementId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      locationData: pulumi.decodeObjectInput(
        map['locationData'],
        GatewayLocationData.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
