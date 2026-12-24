// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// User level password validation policy.
class const UserPasswordValidationPolicySqladminV1beta4({
  /// Number of failed login attempts allowed before user get locked.
  final pulumi.Input<int?>? allowedFailedAttempts,

  /// If true, failed login attempts check will be enabled.
  final pulumi.Input<bool?>? enableFailedAttemptsCheck,

  /// If true, the user must specify the current password before changing the password. This flag is supported only for MySQL.
  final pulumi.Input<bool?>? enablePasswordVerification,

  /// Expiration duration after password is updated.
  final pulumi.Input<String?>? passwordExpirationDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedFailedAttempts': ?allowedFailedAttempts,
      'enableFailedAttemptsCheck': ?enableFailedAttemptsCheck,
      'enablePasswordVerification': ?enablePasswordVerification,
      'passwordExpirationDuration': ?passwordExpirationDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedFailedAttempts: pulumi.decodeOptionalInput(
        map['allowedFailedAttempts'],
        pulumi.decodeInt,
      ),
      enableFailedAttemptsCheck: pulumi.decodeOptionalInput(
        map['enableFailedAttemptsCheck'],
        pulumi.decodeBool,
      ),
      enablePasswordVerification: pulumi.decodeOptionalInput(
        map['enablePasswordVerification'],
        pulumi.decodeBool,
      ),
      passwordExpirationDuration: pulumi.decodeOptionalInput(
        map['passwordExpirationDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
