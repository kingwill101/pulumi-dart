// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_intune_get_android_mampolicy_by_name_args_doc}
/// Arguments for getAndroidMAMPolicyByName.
/// {@endtemplate}
/// {@macro pulumi_intune_get_android_mampolicy_by_name_args_doc}
class const GetAndroidMAMPolicyByNameArgs({
  /// Location hostName for the tenant
  required final pulumi.Input<String> hostName,

  /// Unique name for the policy
  required final pulumi.Input<String> policyName,

  /// select specific fields in entity.
  final pulumi.Input<String?>? select,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostName': hostName,
      'policyName': policyName,
      'select': ?select,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      policyName: pulumi.decodeInput(map['policyName'], pulumi.decodeString),
      select: pulumi.decodeOptionalInput(map['select'], pulumi.decodeString),
    );
  }
}
