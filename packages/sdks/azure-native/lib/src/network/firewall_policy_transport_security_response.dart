// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_certificate_authority_response.dart';

/// Configuration needed to perform TLS termination & initiation.
class const FirewallPolicyTransportSecurityResponse({
  /// The CA used for intermediate CA generation.
  final pulumi.Input<FirewallPolicyCertificateAuthorityResponse?>?
  certificateAuthority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthority':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyCertificateAuthorityResponse,
            Map<String, dynamic>
          >(certificateAuthority, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthority: pulumi.decodeOptionalObjectInput(
        map['certificateAuthority'],
        FirewallPolicyCertificateAuthorityResponse.fromMap,
      ),
    );
  }
}
