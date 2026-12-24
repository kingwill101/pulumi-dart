// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpacecraftLink({
  /// Bandwidth in Mhz.
  required final pulumi.Input<double> bandwidthMhz,

  /// Center frequency in Mhz.
  ///
  /// &gt; **Note:** The value of `centerFrequencyMhz +/- bandwidthMhz / 2` should fall in one of these ranges: `Uplink/LHCP`: [2025, 2120]; `Uplink/Linear`: [399, 403],[435, 438],[449, 451]; `Uplink/RHCP`: [399, 403],[435, 438],[449, 451],[2025, 2120]; `Downlink/LHCP`: [2200, 2300], [7500, 8400]; `Downlink/Linear`: [399, 403], [435, 438], [449, 451]; Downlink/Linear`: [399, 403], [435, 438], [449, 451], [2200, 2300], [7500, 8400]
  required final pulumi.Input<double> centerFrequencyMhz,

  /// Direction if the communication. Possible values are `Uplink` and `Downlink`.
  required final pulumi.Input<String> direction,

  /// Name of the link.
  required final pulumi.Input<String> name,

  /// Polarization. Possible values are `RHCP`, `LHCP`, `linearVertical` and `linearHorizontal`.
  required final pulumi.Input<String> polarization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidthMhz': bandwidthMhz,
      'centerFrequencyMhz': centerFrequencyMhz,
      'direction': direction,
      'name': name,
      'polarization': polarization,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidthMhz: pulumi.decodeInput(
        map['bandwidthMhz'],
        pulumi.decodeNumber,
      ),
      centerFrequencyMhz: pulumi.decodeInput(
        map['centerFrequencyMhz'],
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
