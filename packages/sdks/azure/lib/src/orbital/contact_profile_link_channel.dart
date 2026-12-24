// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_profile_link_channel_end_point.dart';

class const ContactProfileLinkChannel({
  /// Bandwidth in MHz.
  required final pulumi.Input<double> bandwidthMhz,

  /// Center frequency in MHz.
  required final pulumi.Input<double> centerFrequencyMhz,

  /// Copy of the modem configuration file such as Kratos QRadio or Kratos QuantumRx. Only valid for downlink directions. If provided, the modem connects to the customer endpoint and sends demodulated data instead of a VITA.49 stream.
  final pulumi.Input<String?>? demodulationConfiguration,

  /// Customer End point to store/retrieve data during a contact. An `endPoint` block as defined below.
  required final pulumi.Input<List<ContactProfileLinkChannelEndPoint>>
  endPoints,

  /// Copy of the modem configuration file such as Kratos QRadio. Only valid for uplink directions. If provided, the modem connects to the customer endpoint and accepts commands from the customer instead of a VITA.49 stream.
  final pulumi.Input<String?>? modulationConfiguration,

  /// Name of the channel.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidthMhz': bandwidthMhz,
      'centerFrequencyMhz': centerFrequencyMhz,
      'demodulationConfiguration': ?demodulationConfiguration,
      'endPoints':
          pulumi.Input.mapInputValue<
            List<ContactProfileLinkChannelEndPoint>,
            List<Map<String, dynamic>>
          >(
            endPoints,
            (value) =>
                pulumi.Input.encodeList<
                  ContactProfileLinkChannelEndPoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'modulationConfiguration': ?modulationConfiguration,
      'name': name,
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
      demodulationConfiguration: pulumi.decodeOptionalInput(
        map['demodulationConfiguration'],
        pulumi.decodeString,
      ),
      endPoints: pulumi.decodeInput(
        map['endPoints'],
        (value) => pulumi.decodeObjectList(
          value,
          ContactProfileLinkChannelEndPoint.fromMap,
        ),
      ),
      modulationConfiguration: pulumi.decodeOptionalInput(
        map['modulationConfiguration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
