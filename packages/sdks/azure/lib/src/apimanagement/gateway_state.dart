// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gateway_location_data.dart';

/// Input properties used for looking up and filtering Gateway resources.
class const GatewayState({
  /// The ID of the API Management Resource in which the gateway will be created. Changing this forces a new API Management Gateway resource to be created.
  final pulumi.Input<String?>? apiManagementId,

  /// The description of the API Management Gateway.
  final pulumi.Input<String?>? description,

  /// A `locationData` block as documented below.
  final pulumi.Input<GatewayLocationData?>? locationData,

  /// The name which should be used for the API Management Gateway. Changing this forces a new API Management Gateway to be created.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementId': ?apiManagementId,
      'description': ?description,
      'locationData':
          ?pulumi.Input.mapOptionalInputValue<
            GatewayLocationData,
            Map<String, dynamic>
          >(locationData, (value) => value.toMap()),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementId: pulumi.decodeOptionalInput(
        map['apiManagementId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      locationData: pulumi.decodeOptionalObjectInput(
        map['locationData'],
        GatewayLocationData.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
