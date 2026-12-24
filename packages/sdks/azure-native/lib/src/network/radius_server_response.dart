// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Radius Server Settings.
class const RadiusServerResponse({
  /// The address of this radius server.
  required final pulumi.Input<String> radiusServerAddress,

  /// The initial score assigned to this radius server.
  final pulumi.Input<double?>? radiusServerScore,

  /// The secret used for this radius server.
  final pulumi.Input<String?>? radiusServerSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'radiusServerAddress': radiusServerAddress,
      'radiusServerScore': ?radiusServerScore,
      'radiusServerSecret': ?radiusServerSecret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      radiusServerAddress: pulumi.decodeInput(
        map['radiusServerAddress'],
        pulumi.decodeString,
      ),
      radiusServerScore: pulumi.decodeOptionalInput(
        map['radiusServerScore'],
        pulumi.decodeNumber,
      ),
      radiusServerSecret: pulumi.decodeOptionalInput(
        map['radiusServerSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
