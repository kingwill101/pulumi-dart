// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'end_point_response.dart';

/// Contact Profile Link Channel.
class const ContactProfileLinkChannelResponse({
  /// Bandwidth in MHz.
  required final pulumi.Input<double> bandwidthMHz,

  /// Center Frequency in MHz.
  required final pulumi.Input<double> centerFrequencyMHz,

  /// Currently unused.
  final pulumi.Input<String?>? decodingConfiguration,

  /// Copy of the modem configuration file such as Kratos QRadio or Kratos QuantumRx. Only valid for downlink directions. If provided, the modem connects to the customer endpoint and sends demodulated data instead of a VITA.49 stream.
  final pulumi.Input<String?>? demodulationConfiguration,

  /// Currently unused.
  final pulumi.Input<String?>? encodingConfiguration,

  /// Customer end point to store and retrieve data during a contact with the spacecraft.
  required final pulumi.Input<EndPointResponse> endPoint,

  /// Copy of the modem configuration file such as Kratos QRadio. Only valid for uplink directions. If provided, the modem connects to the customer endpoint and accepts commands from the customer instead of a VITA.49 stream.
  final pulumi.Input<String?>? modulationConfiguration,

  /// Channel name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidthMHz': bandwidthMHz,
      'centerFrequencyMHz': centerFrequencyMHz,
      'decodingConfiguration': ?decodingConfiguration,
      'demodulationConfiguration': ?demodulationConfiguration,
      'encodingConfiguration': ?encodingConfiguration,
      'endPoint':
          pulumi.Input.mapInputValue<EndPointResponse, Map<String, dynamic>>(
            endPoint,
            (value) => value.toMap(),
          ),
      'modulationConfiguration': ?modulationConfiguration,
      'name': name,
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
      decodingConfiguration: pulumi.decodeOptionalInput(
        map['decodingConfiguration'],
        pulumi.decodeString,
      ),
      demodulationConfiguration: pulumi.decodeOptionalInput(
        map['demodulationConfiguration'],
        pulumi.decodeString,
      ),
      encodingConfiguration: pulumi.decodeOptionalInput(
        map['encodingConfiguration'],
        pulumi.decodeString,
      ),
      endPoint: pulumi.decodeObjectInput(
        map['endPoint'],
        EndPointResponse.fromMap,
      ),
      modulationConfiguration: pulumi.decodeOptionalInput(
        map['modulationConfiguration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
