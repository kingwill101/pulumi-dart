// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// State of the latest attempt to authorize a domain for certificate issuance.
class const AuthorizationAttemptInfoResponse({
  /// Human readable explanation for reaching the state. Provided to help address the configuration issues. Not guaranteed to be stable. For programmatic access use FailureReason enum.
  required final pulumi.Input<String> details,

  /// Domain name of the authorization attempt.
  required final pulumi.Input<String> domain,

  /// Reason for failure of the authorization attempt for the domain.
  required final pulumi.Input<String> failureReason,

  /// State of the domain for managed certificate issuance.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details': details,
      'domain': domain,
      'failureReason': failureReason,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeInput(map['details'], pulumi.decodeString),
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      failureReason: pulumi.decodeInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
