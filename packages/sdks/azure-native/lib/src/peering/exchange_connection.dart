// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bgp_session.dart';

/// The properties that define an exchange connection.
class const ExchangeConnection({
  /// The BGP session associated with the connection.
  final pulumi.Input<BgpSession?>? bgpSession,

  /// The unique identifier (GUID) for the connection.
  final pulumi.Input<String?>? connectionIdentifier,

  /// The PeeringDB.com ID of the facility at which the connection has to be set up.
  final pulumi.Input<int?>? peeringDBFacilityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpSession':
          ?pulumi.Input.mapOptionalInputValue<BgpSession, Map<String, dynamic>>(
            bgpSession,
            (value) => value.toMap(),
          ),
      'connectionIdentifier': ?connectionIdentifier,
      'peeringDBFacilityId': ?peeringDBFacilityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
    );
  }
}
