// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// List of authorized spacecraft links per ground station and the expiration date of the authorization.
class const SpacecraftLink({
  /// Bandwidth in MHz.
  required final pulumi.Input<double> bandwidthMHz,

  /// Center Frequency in MHz.
  required final pulumi.Input<double> centerFrequencyMHz,

  /// Direction (Uplink or Downlink).
  required final pulumi.Input<dynamic> direction,

  /// Link name.
  required final pulumi.Input<String> name,

  /// Polarization. e.g. (RHCP, LHCP).
  required final pulumi.Input<dynamic> polarization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidthMHz': bandwidthMHz,
      'centerFrequencyMHz': centerFrequencyMHz,
      'direction': direction,
      'name': name,
      'polarization': polarization,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidthMHz: pulumi.decodeInput(
        map['bandwidthMHz'],
        pulumi.decodeNumber,
      ),
      centerFrequencyMHz: pulumi.decodeInput(
        map['centerFrequencyMHz'],
        pulumi.decodeNumber,
      ),
      direction: pulumi.decodeInput(map['direction'], (value) => value),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      polarization: pulumi.decodeInput(map['polarization'], (value) => value),
    );
  }
}
