// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NextGenerationFirewallVirtualNetworkStrataCloudManagerNetworkProfileVnetConfiguration({
  /// The IP of trusted subnet for UDR.
  final pulumi.Input<String?>? ipOfTrustForUserDefinedRoutes,

  /// The ID of the Trust subnet.
  final pulumi.Input<String?>? trustedSubnetId,

  /// The ID of the UnTrust subnet.
  final pulumi.Input<String?>? untrustedSubnetId,

  /// The ID of the Virtual Network.
  required final pulumi.Input<String> virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipOfTrustForUserDefinedRoutes': ?ipOfTrustForUserDefinedRoutes,
      'trustedSubnetId': ?trustedSubnetId,
      'untrustedSubnetId': ?untrustedSubnetId,
      'virtualNetworkId': virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipOfTrustForUserDefinedRoutes: pulumi.decodeOptionalInput(
        map['ipOfTrustForUserDefinedRoutes'],
        pulumi.decodeString,
      ),
      trustedSubnetId: pulumi.decodeOptionalInput(
        map['trustedSubnetId'],
        pulumi.decodeString,
      ),
      untrustedSubnetId: pulumi.decodeOptionalInput(
        map['untrustedSubnetId'],
        pulumi.decodeString,
      ),
      virtualNetworkId: pulumi.decodeInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
