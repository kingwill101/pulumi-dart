// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineDestinationAuthenticationConfigGoogleOidc({
  /// Audience to be used to generate the OIDC Token. The audience claim
  /// identifies the recipient that the JWT is intended for. If
  /// unspecified, the destination URI will be used.
  final pulumi.Input<String?>? audience,

  /// Service account email used to generate the OIDC Token.
  /// The principal who calls this API must have
  /// iam.serviceAccounts.actAs permission in the service account. See
  /// https://cloud.google.com/iam/docs/understanding-service-accounts
  /// for more information. Eventarc service agents must have
  /// roles/roles/iam.serviceAccountTokenCreator role to allow the
  /// Pipeline to create OpenID tokens for authenticated requests.
  required final pulumi.Input<String> serviceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audience': ?audience,
      'serviceAccount': serviceAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audience: pulumi.decodeOptionalInput(
        map['audience'],
        pulumi.decodeString,
      ),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
