// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_dls_prefix_binding_dls_prefix_binding_args_doc}
/// The set of arguments for DlsPrefixBinding.
/// {@endtemplate}
/// {@macro pulumi_index_dls_prefix_binding_dls_prefix_binding_args_doc}
class const DlsPrefixBindingArgs({
  /// Identifier of a Cloudflare account.
  required final pulumi.Input<String> accountId,

  /// IP prefix in CIDR notation to bind.
  required final pulumi.Input<String> cidr,

  /// The ID of the parent IP prefix that contains the CIDR.
  required final pulumi.Input<String> prefixId,

  /// Region key from managed regions (e.g., "us", "eu").
  required final pulumi.Input<String> regionKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'cidr': cidr,
      'prefixId': prefixId,
      'regionKey': regionKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      cidr: pulumi.decodeInput(map['cidr'], pulumi.decodeString),
      prefixId: pulumi.decodeInput(map['prefixId'], pulumi.decodeString),
      regionKey: pulumi.decodeInput(map['regionKey'], pulumi.decodeString),
    );
  }
}
