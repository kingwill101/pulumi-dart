// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'magic_transit_site_location.dart';

/// Input properties used for looking up and filtering MagicTransitSite resources.
class const MagicTransitSiteState({
  /// Identifier
  final pulumi.Input<String?>? accountId,

  /// Magic Connector identifier tag.
  final pulumi.Input<String?>? connectorId,
  final pulumi.Input<String?>? description,

  /// Site high availability mode. If set to true, the site can have two connectors and runs in high availability mode.
  final pulumi.Input<bool?>? haMode,

  /// Location of site in latitude and longitude.
  final pulumi.Input<MagicTransitSiteLocation?>? location,

  /// The name of the site.
  final pulumi.Input<String?>? name,

  /// Magic Connector identifier tag. Used when high availability mode is on.
  final pulumi.Input<String?>? secondaryConnectorId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'connectorId': ?connectorId,
      'description': ?description,
      'haMode': ?haMode,
      'location':
          ?pulumi.Input.mapOptionalInputValue<
            MagicTransitSiteLocation,
            Map<String, dynamic>
          >(location, (value) => value.toMap()),
      'name': ?name,
      'secondaryConnectorId': ?secondaryConnectorId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      connectorId: pulumi.decodeOptionalInput(
        map['connectorId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      haMode: pulumi.decodeOptionalInput(map['haMode'], pulumi.decodeBool),
      location: pulumi.decodeOptionalObjectInput(
        map['location'],
        MagicTransitSiteLocation.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      secondaryConnectorId: pulumi.decodeOptionalInput(
        map['secondaryConnectorId'],
        pulumi.decodeString,
      ),
    );
  }
}
