// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sign_in_behavior_redirect_condition.dart';

/// Controls sign-in behavior.
class const SignInBehavior({
  /// When to redirect sign-ins to the IdP.
  final pulumi.Input<SignInBehaviorRedirectCondition?>? redirectCondition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'redirectCondition':
          ?pulumi.Input.mapOptionalInputValue<
            SignInBehaviorRedirectCondition,
            String
          >(redirectCondition, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      redirectCondition: pulumi.decodeEnumOptionalInput(
        map['redirectCondition'],
        SignInBehaviorRedirectCondition.fromValue,
      ),
    );
  }
}
