// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_auth_policy_args_doc}
/// The set of arguments for Policy.
/// {@endtemplate}
/// {@macro pulumi_api_auth_policy_args_doc}
class const PolicyArgs({
  /// The OIDC issuer identifier
  final pulumi.Input<String?>? issuerId,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// List of policies
  required final pulumi.Input<List<dynamic>> policies,

  /// The policy identifier
  required final pulumi.Input<String> policyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'issuerId': ?issuerId,
      'orgName': orgName,
      'policies': policies,
      'policyId': policyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      issuerId: pulumi.decodeOptionalInput(
        map['issuerId'],
        pulumi.decodeString,
      ),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      policies: pulumi.decodeInput(
        map['policies'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      policyId: pulumi.decodeInput(map['policyId'], pulumi.decodeString),
    );
  }
}
