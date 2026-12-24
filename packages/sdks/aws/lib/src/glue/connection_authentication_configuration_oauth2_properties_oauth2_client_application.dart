// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionAuthenticationConfigurationOauth2PropertiesOauth2ClientApplication({
  /// Reference to an AWS-managed client application.
  final pulumi.Input<String?>? awsManagedClientApplicationReference,

  /// Client ID for a user-managed client application.
  final pulumi.Input<String?>? userManagedClientApplicationClientId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsManagedClientApplicationReference':
          ?awsManagedClientApplicationReference,
      'userManagedClientApplicationClientId':
          ?userManagedClientApplicationClientId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsManagedClientApplicationReference: pulumi.decodeOptionalInput(
        map['awsManagedClientApplicationReference'],
        pulumi.decodeString,
      ),
      userManagedClientApplicationClientId: pulumi.decodeOptionalInput(
        map['userManagedClientApplicationClientId'],
        pulumi.decodeString,
      ),
    );
  }
}
