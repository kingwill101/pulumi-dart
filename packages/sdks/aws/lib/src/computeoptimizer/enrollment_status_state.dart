// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enrollment_status_timeouts.dart';

/// Input properties used for looking up and filtering EnrollmentStatus resources.
class const EnrollmentStatusState({
  /// Whether to enroll member accounts of the organization if the account is the management account of an organization. Default is `false`.
  final pulumi.Input<bool?>? includeMemberAccounts,

  /// The count of organization member accounts that are opted in to the service, if your account is an organization management account.
  final pulumi.Input<int?>? numberOfMemberAccountsOptedIn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The enrollment status of the account. Valid values: `Active`, `Inactive`.
  final pulumi.Input<String?>? status,
  final pulumi.Input<EnrollmentStatusTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeMemberAccounts': ?includeMemberAccounts,
      'numberOfMemberAccountsOptedIn': ?numberOfMemberAccountsOptedIn,
      'region': ?region,
      'status': ?status,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            EnrollmentStatusTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeMemberAccounts: pulumi.decodeOptionalInput(
        map['includeMemberAccounts'],
        pulumi.decodeBool,
      ),
      numberOfMemberAccountsOptedIn: pulumi.decodeOptionalInput(
        map['numberOfMemberAccountsOptedIn'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        EnrollmentStatusTimeouts.fromMap,
      ),
    );
  }
}
