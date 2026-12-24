// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration related to restricting a user's ability to affect their account.
class const GoogleCloudIdentitytoolkitAdminV2ClientPermissionsResponse({
  /// When true, end users cannot delete their account on the associated project through any of our API methods
  required final pulumi.Input<bool> disabledUserDeletion,

  /// When true, end users cannot sign up for a new account on the associated project through any of our API methods
  required final pulumi.Input<bool> disabledUserSignup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disabledUserDeletion': disabledUserDeletion,
      'disabledUserSignup': disabledUserSignup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disabledUserDeletion: pulumi.decodeInput(
        map['disabledUserDeletion'],
        pulumi.decodeBool,
      ),
      disabledUserSignup: pulumi.decodeInput(
        map['disabledUserSignup'],
        pulumi.decodeBool,
      ),
    );
  }
}
