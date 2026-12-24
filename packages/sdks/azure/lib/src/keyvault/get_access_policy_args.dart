// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_keyvault_get_access_policy_get_access_policy_args_doc}
/// Arguments for getAccessPolicy.
/// {@endtemplate}
/// {@macro pulumi_keyvault_get_access_policy_get_access_policy_args_doc}
class const GetAccessPolicyArgs({
  /// Specifies the name of the Management Template. Possible values are: `Key Management`,
  /// `Secret Management`, `Certificate Management`, `Key & Secret Management`, `Key & Certificate Management`,
  /// `Secret & Certificate Management`,  `Key, Secret, & Certificate Management`
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], pulumi.decodeString));
  }
}
