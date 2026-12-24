// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudngfw_get_local_rulestack_support_info_args_doc}
/// Arguments for getLocalRulestackSupportInfo.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_get_local_rulestack_support_info_args_doc}
class const GetLocalRulestackSupportInfoArgs({
  /// email address on behalf of which this API called
  final pulumi.Input<String?>? email,

  /// LocalRulestack resource name
  required final pulumi.Input<String> localRulestackName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': ?email,
      'localRulestackName': localRulestackName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      localRulestackName: pulumi.decodeInput(
        map['localRulestackName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
