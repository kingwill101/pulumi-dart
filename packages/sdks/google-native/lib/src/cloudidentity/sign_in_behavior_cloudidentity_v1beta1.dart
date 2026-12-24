// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sign_in_behavior_redirect_condition_cloudidentity_v1beta1.dart';

/// Controls sign-in behavior.
class const SignInBehaviorCloudidentityV1beta1({
  /// When to redirect sign-ins to the IdP.
  final pulumi.Input<SignInBehaviorRedirectConditionCloudidentityV1beta1?>?
  redirectCondition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'redirectCondition':
          ?pulumi.Input.mapOptionalInputValue<
            SignInBehaviorRedirectConditionCloudidentityV1beta1,
            String
          >(redirectCondition, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      redirectCondition: pulumi.decodeEnumOptionalInput(
        map['redirectCondition'],
        SignInBehaviorRedirectConditionCloudidentityV1beta1.fromValue,
      ),
    );
  }
}
