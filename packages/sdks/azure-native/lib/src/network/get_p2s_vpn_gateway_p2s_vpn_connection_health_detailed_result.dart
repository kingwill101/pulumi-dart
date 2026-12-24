// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getP2sVpnGatewayP2sVpnConnectionHealthDetailed.
class const GetP2sVpnGatewayP2sVpnConnectionHealthDetailedResult({
  /// Returned sas url of the blob to which the p2s vpn connection detailed health will be written.
  final String? sasUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sasUrl': ?sasUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sasUrl: pulumi.decodeOptional(map['sasUrl'], pulumi.decodeString),
    );
  }
}
