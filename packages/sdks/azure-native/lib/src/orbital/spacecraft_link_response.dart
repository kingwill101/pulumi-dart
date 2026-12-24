// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorized_groundstation_response.dart';

/// List of authorized spacecraft links per ground station and the expiration date of the authorization.
class const SpacecraftLinkResponse({
  /// Authorized Ground Stations
  required final pulumi.Input<List<AuthorizedGroundstationResponse>>
  authorizations,

  /// Bandwidth in MHz.
  required final pulumi.Input<double> bandwidthMHz,

  /// Center Frequency in MHz.
  required final pulumi.Input<double> centerFrequencyMHz,

  /// Direction (Uplink or Downlink).
  required final pulumi.Input<String> direction,

  /// Link name.
  required final pulumi.Input<String> name,

  /// Polarization. e.g. (RHCP, LHCP).
  required final pulumi.Input<String> polarization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizations':
          pulumi.Input.mapInputValue<
            List<AuthorizedGroundstationResponse>,
            List<Map<String, dynamic>>
          >(
            authorizations,
            (value) =>
                pulumi.Input.encodeList<
                  AuthorizedGroundstationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bandwidthMHz': bandwidthMHz,
      'centerFrequencyMHz': centerFrequencyMHz,
      'direction': direction,
      'name': name,
      'polarization': polarization,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizations: pulumi.decodeInput(
        map['authorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          AuthorizedGroundstationResponse.fromMap,
        ),
      ),
      bandwidthMHz: pulumi.decodeInput(
        map['bandwidthMHz'],
        pulumi.decodeNumber,
      ),
      centerFrequencyMHz: pulumi.decodeInput(
        map['centerFrequencyMHz'],
        pulumi.decodeNumber,
      ),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      polarization: pulumi.decodeInput(
        map['polarization'],
        pulumi.decodeString,
      ),
    );
  }
}
