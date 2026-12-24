// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_dls_prefix_binding_get_dls_prefix_binding_args_doc}
/// Arguments for getDlsPrefixBinding.
/// {@endtemplate}
/// {@macro pulumi_index_get_dls_prefix_binding_get_dls_prefix_binding_args_doc}
class const GetDlsPrefixBindingArgs({
  /// Identifier of a Cloudflare account.
  required final pulumi.Input<String> accountId,

  /// Unique identifier for the prefix binding.
  required final pulumi.Input<String> bindingId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId, 'bindingId': bindingId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      bindingId: pulumi.decodeInput(map['bindingId'], pulumi.decodeString),
    );
  }
}
