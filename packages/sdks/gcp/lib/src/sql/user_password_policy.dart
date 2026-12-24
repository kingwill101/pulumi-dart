// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_password_policy_status.dart';

class const UserPasswordPolicy({
  /// Number of failed attempts allowed before the user get locked.
  final pulumi.Input<int?>? allowedFailedAttempts,

  /// If true, the check that will lock user after too many failed login attempts will be enabled.
  final pulumi.Input<bool?>? enableFailedAttemptsCheck,

  /// If true, the user must specify the current password before changing the password. This flag is supported only for MySQL.
  final pulumi.Input<bool?>? enablePasswordVerification,

  /// Password expiration duration with one week grace period.
  final pulumi.Input<String?>? passwordExpirationDuration,

  /// The password status of the user. Structure is documented below.
  final pulumi.Input<List<UserPasswordPolicyStatus>?>? statuses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedFailedAttempts': ?allowedFailedAttempts,
      'enableFailedAttemptsCheck': ?enableFailedAttemptsCheck,
      'enablePasswordVerification': ?enablePasswordVerification,
      'passwordExpirationDuration': ?passwordExpirationDuration,
      'statuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserPasswordPolicyStatus>,
            List<Map<String, dynamic>>
          >(
            statuses,
            (value) =>
                pulumi.Input.encodeList<
                  UserPasswordPolicyStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      statuses: pulumi.decodeOptionalInput(
        map['statuses'],
        (value) =>
            pulumi.decodeObjectList(value, UserPasswordPolicyStatus.fromMap),
      ),
    );
  }
}
