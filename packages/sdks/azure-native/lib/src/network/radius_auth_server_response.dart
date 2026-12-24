// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gateway or VpnServerConfiguration Radius server with radius secret details
class const RadiusAuthServerResponse({
  /// Radius server IPAddress
  final pulumi.Input<String?>? radiusServerAddress,

  /// Radius server secret
  final pulumi.Input<String?>? radiusServerSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'radiusServerAddress': ?radiusServerAddress,
      'radiusServerSecret': ?radiusServerSecret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      radiusServerAddress: pulumi.decodeOptionalInput(
        map['radiusServerAddress'],
        pulumi.decodeString,
      ),
      radiusServerSecret: pulumi.decodeOptionalInput(
        map['radiusServerSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
