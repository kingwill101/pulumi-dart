// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationPortalOptionSignInOption({
  /// URL that accepts authentication requests for an application.
  required final pulumi.Input<String> applicationUrl,

  /// How IAM Identity Center navigates the user to the target application.
  required final pulumi.Input<String> origin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationUrl': applicationUrl,
      'origin': origin,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationUrl: pulumi.decodeInput(
        map['applicationUrl'],
        pulumi.decodeString,
      ),
      origin: pulumi.decodeInput(map['origin'], pulumi.decodeString),
    );
  }
}
