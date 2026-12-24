// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConnectionAuthenticationConfigurationOauth2PropertyOauth2ClientApplication({
  /// Reference to the AWS managed client application.
  required final pulumi.Input<String> awsManagedClientApplicationReference,

  /// Client ID of the user-managed client application.
  required final pulumi.Input<String> userManagedClientApplicationClientId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsManagedClientApplicationReference':
          awsManagedClientApplicationReference,
      'userManagedClientApplicationClientId':
          userManagedClientApplicationClientId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsManagedClientApplicationReference: pulumi.decodeInput(
        map['awsManagedClientApplicationReference'],
        pulumi.decodeString,
      ),
      userManagedClientApplicationClientId: pulumi.decodeInput(
        map['userManagedClientApplicationClientId'],
        pulumi.decodeString,
      ),
    );
  }
}
