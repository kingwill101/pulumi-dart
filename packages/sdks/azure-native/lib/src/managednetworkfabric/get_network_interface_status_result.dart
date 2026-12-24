// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNetworkInterfaceStatus.
class const GetNetworkInterfaceStatusResult({
  /// The interface administrative state.
  final String? administrativeState,

  /// Connected to ARM resource or external interface
  final String? connectedTo,

  /// The interface operational status.
  final String? operationalStatus,

  /// The physical status.
  final String? phyStatus,

  /// The interface transceiver type. Example: up or down
  final String? transceiverStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administrativeState': ?administrativeState,
      'connectedTo': ?connectedTo,
      'operationalStatus': ?operationalStatus,
      'phyStatus': ?phyStatus,
      'transceiverStatus': ?transceiverStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administrativeState: pulumi.decodeOptional(
        map['administrativeState'],
        pulumi.decodeString,
      ),
      connectedTo: pulumi.decodeOptional(
        map['connectedTo'],
        pulumi.decodeString,
      ),
      operationalStatus: pulumi.decodeOptional(
        map['operationalStatus'],
        pulumi.decodeString,
      ),
      phyStatus: pulumi.decodeOptional(map['phyStatus'], pulumi.decodeString),
      transceiverStatus: pulumi.decodeOptional(
        map['transceiverStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
