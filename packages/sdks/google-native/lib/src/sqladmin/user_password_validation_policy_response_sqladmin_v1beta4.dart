// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'password_status_response_sqladmin_v1beta4.dart';

/// User level password validation policy.
class const UserPasswordValidationPolicyResponseSqladminV1beta4({
  /// Number of failed login attempts allowed before user get locked.
  required final pulumi.Input<int> allowedFailedAttempts,

  /// If true, failed login attempts check will be enabled.
  required final pulumi.Input<bool> enableFailedAttemptsCheck,

  /// If true, the user must specify the current password before changing the password. This flag is supported only for MySQL.
  required final pulumi.Input<bool> enablePasswordVerification,

  /// Expiration duration after password is updated.
  required final pulumi.Input<String> passwordExpirationDuration,

  /// Read-only password status.
  required final pulumi.Input<PasswordStatusResponseSqladminV1beta4> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedFailedAttempts': allowedFailedAttempts,
      'enableFailedAttemptsCheck': enableFailedAttemptsCheck,
      'enablePasswordVerification': enablePasswordVerification,
      'passwordExpirationDuration': passwordExpirationDuration,
      'status':
          pulumi.Input.mapInputValue<
            PasswordStatusResponseSqladminV1beta4,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedFailedAttempts: pulumi.decodeInput(
        map['allowedFailedAttempts'],
        pulumi.decodeInt,
      ),
      enableFailedAttemptsCheck: pulumi.decodeInput(
        map['enableFailedAttemptsCheck'],
        pulumi.decodeBool,
      ),
      enablePasswordVerification: pulumi.decodeInput(
        map['enablePasswordVerification'],
        pulumi.decodeBool,
      ),
      passwordExpirationDuration: pulumi.decodeInput(
        map['passwordExpirationDuration'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeObjectInput(
        map['status'],
        PasswordStatusResponseSqladminV1beta4.fromMap,
      ),
    );
  }
}
