// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// TransitOptionParams Properties
class const TransitOptionParamsResponse({
  /// Transit Option Params remoteVirtualNetworkId.
  final pulumi.Input<String?>? remoteVirtualNetworkId,

  /// Transit Option Params scaleUnits.
  final pulumi.Input<double?>? scaleUnits,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'remoteVirtualNetworkId': ?remoteVirtualNetworkId,
      'scaleUnits': ?scaleUnits,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      remoteVirtualNetworkId: pulumi.decodeOptionalInput(
        map['remoteVirtualNetworkId'],
        pulumi.decodeString,
      ),
      scaleUnits: pulumi.decodeOptionalInput(
        map['scaleUnits'],
        pulumi.decodeNumber,
      ),
    );
  }
}
