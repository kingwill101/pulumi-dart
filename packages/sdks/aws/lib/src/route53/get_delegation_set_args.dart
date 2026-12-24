// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_get_delegation_set_get_delegation_set_args_doc}
/// Arguments for getDelegationSet.
/// {@endtemplate}
/// {@macro pulumi_route53_get_delegation_set_get_delegation_set_args_doc}
class const GetDelegationSetArgs({
  /// Delegation set ID.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeInput(map['id'], pulumi.decodeString));
  }
}
