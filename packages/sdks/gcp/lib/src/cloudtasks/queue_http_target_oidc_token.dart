// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const QueueHttpTargetOidcToken({
  /// Audience to be used when generating OIDC token. If not specified, the URI specified in target will be used.
  final pulumi.Input<String?>? audience,

  /// Service account email to be used for generating OIDC token.
  /// The service account must be within the same project as the queue.
  /// The caller must have iam.serviceAccounts.actAs permission for the service account.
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
