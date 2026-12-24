// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SubscriptionPushConfigOidcToken({
  /// Audience to be used when generating OIDC token. The audience claim
  /// identifies the recipients that the JWT is intended for. The audience
  /// value is a single case-sensitive string. Having multiple values (array)
  /// for the audience field is not supported. More info about the OIDC JWT
  /// token audience here: https://tools.ietf.org/html/rfc7519#section-4.1.3
  /// Note: if not specified, the Push endpoint URL will be used.
  final pulumi.Input<String?>? audience,

  /// Service account email to be used for generating the OIDC token.
  /// The caller (for subscriptions.create, subscriptions.patch, and
  /// subscriptions.modifyPushConfig RPCs) must have the
  /// iam.serviceAccounts.actAs permission for the service account.
  required final pulumi.Input<String> serviceAccountEmail,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audience': ?audience,
      'serviceAccountEmail': serviceAccountEmail,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audience: pulumi.decodeOptionalInput(
        map['audience'],
        pulumi.decodeString,
      ),
      serviceAccountEmail: pulumi.decodeInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
    );
  }
}
