// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_magic_transit_sites_result_location.dart';

class const GetMagicTransitSitesResult({
  /// Magic Connector identifier tag.
  required final pulumi.Input<String> connectorId,
  required final pulumi.Input<String> description,

  /// Site high availability mode. If set to true, the site can have two connectors and runs in high availability mode.
  required final pulumi.Input<bool> haMode,

  /// Identifier
  required final pulumi.Input<String> id,

  /// Location of site in latitude and longitude.
  required final pulumi.Input<GetMagicTransitSitesResultLocation> location,

  /// The name of the site.
  required final pulumi.Input<String> name,

  /// Magic Connector identifier tag. Used when high availability mode is on.
  required final pulumi.Input<String> secondaryConnectorId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorId': connectorId,
      'description': description,
      'haMode': haMode,
      'id': id,
      'location':
          pulumi.Input.mapInputValue<
            GetMagicTransitSitesResultLocation,
            Map<String, dynamic>
          >(location, (value) => value.toMap()),
      'name': name,
      'secondaryConnectorId': secondaryConnectorId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorId: pulumi.decodeInput(map['connectorId'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      haMode: pulumi.decodeInput(map['haMode'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeObjectInput(
        map['location'],
        GetMagicTransitSitesResultLocation.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      secondaryConnectorId: pulumi.decodeInput(
        map['secondaryConnectorId'],
        pulumi.decodeString,
      ),
    );
  }
}
