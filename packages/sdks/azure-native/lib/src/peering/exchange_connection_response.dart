// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bgp_session_response.dart';

/// The properties that define an exchange connection.
class const ExchangeConnectionResponse({
  /// The BGP session associated with the connection.
  final pulumi.Input<BgpSessionResponse?>? bgpSession,

  /// The unique identifier (GUID) for the connection.
  final pulumi.Input<String?>? connectionIdentifier,

  /// The state of the connection.
  required final pulumi.Input<String> connectionState,

  /// The error message related to the connection state, if any.
  required final pulumi.Input<String> errorMessage,

  /// The PeeringDB.com ID of the facility at which the connection has to be set up.
  final pulumi.Input<int?>? peeringDBFacilityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpSession':
          ?pulumi.Input.mapOptionalInputValue<
            BgpSessionResponse,
            Map<String, dynamic>
          >(bgpSession, (value) => value.toMap()),
      'connectionIdentifier': ?connectionIdentifier,
      'connectionState': connectionState,
      'errorMessage': errorMessage,
      'peeringDBFacilityId': ?peeringDBFacilityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpSession: pulumi.decodeOptionalObjectInput(
        map['bgpSession'],
        BgpSessionResponse.fromMap,
      ),
      connectionIdentifier: pulumi.decodeOptionalInput(
        map['connectionIdentifier'],
        pulumi.decodeString,
      ),
      connectionState: pulumi.decodeInput(
        map['connectionState'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      peeringDBFacilityId: pulumi.decodeOptionalInput(
        map['peeringDBFacilityId'],
        pulumi.decodeInt,
      ),
    );
  }
}
