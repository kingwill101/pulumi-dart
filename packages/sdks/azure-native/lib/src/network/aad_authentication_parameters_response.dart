// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AAD Vpn authentication type related parameters.
class const AadAuthenticationParametersResponse({
  /// AAD Vpn authentication parameter AAD audience.
  final pulumi.Input<String?>? aadAudience,

  /// AAD Vpn authentication parameter AAD issuer.
  final pulumi.Input<String?>? aadIssuer,

  /// AAD Vpn authentication parameter AAD tenant.
  final pulumi.Input<String?>? aadTenant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadAudience': ?aadAudience,
      'aadIssuer': ?aadIssuer,
      'aadTenant': ?aadTenant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadAudience: pulumi.decodeOptionalInput(
        map['aadAudience'],
        pulumi.decodeString,
      ),
      aadIssuer: pulumi.decodeOptionalInput(
        map['aadIssuer'],
        pulumi.decodeString,
      ),
      aadTenant: pulumi.decodeOptionalInput(
        map['aadTenant'],
        pulumi.decodeString,
      ),
    );
  }
}
