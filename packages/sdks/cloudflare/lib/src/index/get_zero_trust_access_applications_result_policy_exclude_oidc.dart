// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultPolicyExcludeOidc({
  /// The name of the OIDC claim.
  required final pulumi.Input<String> claimName,

  /// The OIDC claim value to look for.
  required final pulumi.Input<String> claimValue,

  /// The ID of your OIDC identity provider.
  required final pulumi.Input<String> identityProviderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'claimName': claimName,
      'claimValue': claimValue,
      'identityProviderId': identityProviderId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      claimName: pulumi.decodeInput(map['claimName'], pulumi.decodeString),
      claimValue: pulumi.decodeInput(map['claimValue'], pulumi.decodeString),
      identityProviderId: pulumi.decodeInput(
        map['identityProviderId'],
        pulumi.decodeString,
      ),
    );
  }
}
