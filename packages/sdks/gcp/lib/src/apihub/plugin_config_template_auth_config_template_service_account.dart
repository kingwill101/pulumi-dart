// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PluginConfigTemplateAuthConfigTemplateServiceAccount({
  /// The service account to be used for authenticating request.
  /// The `iam.serviceAccounts.getAccessToken` permission should be granted on
  /// this service account to the impersonator service account.
  required final pulumi.Input<String> serviceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serviceAccount': serviceAccount};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
