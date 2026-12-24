// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetExperienceConfigurationUserIdentityConfiguration({
  /// AWS SSO field name that contains the identifiers of your users, such as their emails.
  required final pulumi.Input<String> identityAttributeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'identityAttributeName': identityAttributeName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityAttributeName: pulumi.decodeInput(
        map['identityAttributeName'],
        pulumi.decodeString,
      ),
    );
  }
}
