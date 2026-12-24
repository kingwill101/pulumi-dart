// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bgp_session_response.dart';

/// The properties that define a direct connection.
class const DirectConnectionResponse({
  /// The bandwidth of the connection.
  final pulumi.Input<int?>? bandwidthInMbps,

  /// The BGP session associated with the connection.
  final pulumi.Input<BgpSessionResponse?>? bgpSession,

  /// The unique identifier (GUID) for the connection.
  final pulumi.Input<String?>? connectionIdentifier,

  /// The state of the connection.
  required final pulumi.Input<String> connectionState,

  /// The error message related to the connection state, if any.
  required final pulumi.Input<String> errorMessage,

  /// The ID used within Microsoft's peering provisioning system to track the connection
  required final pulumi.Input<String> microsoftTrackingId,

  /// The PeeringDB.com ID of the facility at which the connection has to be set up.
  final pulumi.Input<int?>? peeringDBFacilityId,

  /// The bandwidth that is actually provisioned.
  required final pulumi.Input<int> provisionedBandwidthInMbps,

  /// The field indicating if Microsoft provides session ip addresses.
  final pulumi.Input<String?>? sessionAddressProvider,

  /// The flag that indicates whether or not the connection is used for peering service.
  final pulumi.Input<bool?>? useForPeeringService,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidthInMbps': ?bandwidthInMbps,
      'bgpSession':
          ?pulumi.Input.mapOptionalInputValue<
            BgpSessionResponse,
            Map<String, dynamic>
          >(bgpSession, (value) => value.toMap()),
      'connectionIdentifier': ?connectionIdentifier,
      'connectionState': connectionState,
      'errorMessage': errorMessage,
      'microsoftTrackingId': microsoftTrackingId,
      'peeringDBFacilityId': ?peeringDBFacilityId,
      'provisionedBandwidthInMbps': provisionedBandwidthInMbps,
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
      microsoftTrackingId: pulumi.decodeInput(
        map['microsoftTrackingId'],
        pulumi.decodeString,
      ),
      peeringDBFacilityId: pulumi.decodeOptionalInput(
        map['peeringDBFacilityId'],
        pulumi.decodeInt,
      ),
      provisionedBandwidthInMbps: pulumi.decodeInput(
        map['provisionedBandwidthInMbps'],
        pulumi.decodeInt,
      ),
      sessionAddressProvider: pulumi.decodeOptionalInput(
        map['sessionAddressProvider'],
        pulumi.decodeString,
      ),
      useForPeeringService: pulumi.decodeOptionalInput(
        map['useForPeeringService'],
        pulumi.decodeBool,
      ),
    );
  }
}
