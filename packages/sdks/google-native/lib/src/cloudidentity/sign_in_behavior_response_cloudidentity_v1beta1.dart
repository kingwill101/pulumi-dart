// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Controls sign-in behavior.
class const SignInBehaviorResponseCloudidentityV1beta1({
  /// When to redirect sign-ins to the IdP.
  required final pulumi.Input<String> redirectCondition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'redirectCondition': redirectCondition};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      redirectCondition: pulumi.decodeInput(
        map['redirectCondition'],
        pulumi.decodeString,
      ),
    );
  }
}
