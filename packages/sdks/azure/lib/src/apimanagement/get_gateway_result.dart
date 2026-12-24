// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_gateway_location_data.dart';

/// Result data returned by getGateway.
class const GetGatewayResult({
  final String? apiManagementId,

  /// The description of the API Management Gateway.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A `locationData` block as documented below.
  final List<GetGatewayLocationData>? locationDatas,

  /// A canonical name for the geographic or physical location.
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementId': ?apiManagementId,
      'description': ?description,
      'id': ?id,
      'locationDatas': ?switch (locationDatas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetGatewayLocationData, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementId: pulumi.decodeOptional(
        map['apiManagementId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      locationDatas: pulumi.decodeOptional(
        map['locationDatas'],
        (value) =>
            pulumi.decodeObjectList(value, GetGatewayLocationData.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
