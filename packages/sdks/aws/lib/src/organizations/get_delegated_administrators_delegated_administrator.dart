// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetDelegatedAdministratorsDelegatedAdministrator {
  /// ARN of the delegated administrator's account.
  final pulumi.Input<String> arn;
  /// Date when the account was made a delegated administrator.
  final pulumi.Input<String> delegationEnabledDate;
  /// Email address that is associated with the delegated administrator's AWS account.
  final pulumi.Input<String> email;
  /// Unique identifier (ID) of the delegated administrator's account.
  final pulumi.Input<String> id;
  /// Method by which the delegated administrator's account joined the organization.
  final pulumi.Input<String> joinedMethod;
  /// Date when the delegated administrator's account became a part of the organization.
  final pulumi.Input<String> joinedTimestamp;
  /// Friendly name of the delegated administrator's account.
  final pulumi.Input<String> name;
  /// Status of the delegated administrator's account in the organization.
  final pulumi.Input<String> status;

  /// Creates a new [GetDelegatedAdministratorsDelegatedAdministrator].
  /// [arn] ARN of the delegated administrator's account.
  /// [delegationEnabledDate] Date when the account was made a delegated administrator.
  /// [email] Email address that is associated with the delegated administrator's AWS account.
  /// [id] Unique identifier (ID) of the delegated administrator's account.
  /// [joinedMethod] Method by which the delegated administrator's account joined the organization.
  /// [joinedTimestamp] Date when the delegated administrator's account became a part of the organization.
  /// [name] Friendly name of the delegated administrator's account.
  /// [status] Status of the delegated administrator's account in the organization.
  const GetDelegatedAdministratorsDelegatedAdministrator({
    required this.arn,
    required this.delegationEnabledDate,
    required this.email,
    required this.id,
    required this.joinedMethod,
    required this.joinedTimestamp,
    required this.name,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'delegationEnabledDate': delegationEnabledDate,
      'email': email,
      'id': id,
      'joinedMethod': joinedMethod,
      'joinedTimestamp': joinedTimestamp,
      'name': name,
      'status': status,
    };
  }

  factory GetDelegatedAdministratorsDelegatedAdministrator.fromMap(Map<String, dynamic> map) {
    return GetDelegatedAdministratorsDelegatedAdministrator(
      arn: pulumi.Input.fromValue(map['arn'] as String),
      delegationEnabledDate: pulumi.Input.fromValue(map['delegationEnabledDate'] as String),
      email: pulumi.Input.fromValue(map['email'] as String),
      id: pulumi.Input.fromValue(map['id'] as String),
      joinedMethod: pulumi.Input.fromValue(map['joinedMethod'] as String),
      joinedTimestamp: pulumi.Input.fromValue(map['joinedTimestamp'] as String),
      name: pulumi.Input.fromValue(map['name'] as String),
      status: pulumi.Input.fromValue(map['status'] as String),
    );
  }
}
