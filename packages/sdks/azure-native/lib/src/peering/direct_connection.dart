// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bgp_session.dart';

/// The properties that define a direct connection.
class const DirectConnection({
  /// The bandwidth of the connection.
  final pulumi.Input<int?>? bandwidthInMbps,

  /// The BGP session associated with the connection.
  final pulumi.Input<BgpSession?>? bgpSession,

  /// The unique identifier (GUID) for the connection.
  final pulumi.Input<String?>? connectionIdentifier,

  /// The PeeringDB.com ID of the facility at which the connection has to be set up.
  final pulumi.Input<int?>? peeringDBFacilityId,

  /// The field indicating if Microsoft provides session ip addresses.
  final pulumi.Input<dynamic>? sessionAddressProvider,

  /// The flag that indicates whether or not the connection is used for peering service.
  final pulumi.Input<bool?>? useForPeeringService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidthInMbps': ?bandwidthInMbps,
      'bgpSession':
          ?pulumi.Input.mapOptionalInputValue<BgpSession, Map<String, dynamic>>(
            bgpSession,
            (value) => value.toMap(),
          ),
      'connectionIdentifier': ?connectionIdentifier,
      'peeringDBFacilityId': ?peeringDBFacilityId,
      'sessionAddressProvider': ?sessionAddressProvider,
      'useForPeeringService': ?useForPeeringService,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidthInMbps: pulumi.decodeOptionalInput(
        map['bandwidthInMbps'],
        pulumi.decodeInt,
      ),
      bgpSession: pulumi.decodeOptionalObjectInput(
        map['bgpSession'],
        BgpSession.fromMap,
      ),
      connectionIdentifier: pulumi.decodeOptionalInput(
        map['connectionIdentifier'],
        pulumi.decodeString,
      ),
      peeringDBFacilityId: pulumi.decodeOptionalInput(
        map['peeringDBFacilityId'],
        pulumi.decodeInt,
      ),
      sessionAddressProvider: pulumi.decodeOptionalInput(
        map['sessionAddressProvider'],
        (value) => value,
      ),
      useForPeeringService: pulumi.decodeOptionalInput(
        map['useForPeeringService'],
        pulumi.decodeBool,
      ),
    );
  }
}
