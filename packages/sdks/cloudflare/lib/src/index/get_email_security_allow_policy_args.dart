// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_email_security_allow_policy_filter.dart';

/// {@template pulumi_index_get_email_security_allow_policy_get_email_security_allow_policy_args_doc}
/// Arguments for getEmailSecurityAllowPolicy.
/// {@endtemplate}
/// {@macro pulumi_index_get_email_security_allow_policy_get_email_security_allow_policy_args_doc}
class const GetEmailSecurityAllowPolicyArgs({
  required final pulumi.Input<String> accountId,
  final pulumi.Input<GetEmailSecurityAllowPolicyFilter?>? filter,
  final pulumi.Input<String?>? policyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetEmailSecurityAllowPolicyFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'policyId': ?policyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetEmailSecurityAllowPolicyFilter.fromMap,
      ),
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
    );
  }
}
