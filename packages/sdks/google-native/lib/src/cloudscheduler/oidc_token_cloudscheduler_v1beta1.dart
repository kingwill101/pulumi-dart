// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains information needed for generating an [OpenID Connect token](https://developers.google.com/identity/protocols/OpenIDConnect). This type of authorization can be used for many scenarios, including calling Cloud Run, or endpoints where you intend to validate the token yourself.
class const OidcTokenCloudschedulerV1beta1({
  /// Audience to be used when generating OIDC token. If not specified, the URI specified in target will be used.
  final pulumi.Input<String?>? audience,

  /// [Service account email](https://cloud.google.com/iam/docs/service-accounts) to be used for generating OIDC token. The service account must be within the same project as the job. The caller must have iam.serviceAccounts.actAs permission for the service account.
  final pulumi.Input<String?>? serviceAccountEmail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audience': ?audience,
      'serviceAccountEmail': ?serviceAccountEmail,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audience: pulumi.decodeOptionalInput(
        map['audience'],
        pulumi.decodeString,
      ),
      serviceAccountEmail: pulumi.decodeOptionalInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
    );
  }
}
