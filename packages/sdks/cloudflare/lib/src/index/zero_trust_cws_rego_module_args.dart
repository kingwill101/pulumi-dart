// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_cws_rego_module_zero_trust_cws_rego_module_args_doc}
/// The set of arguments for ZeroTrustCwsRegoModule.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_cws_rego_module_zero_trust_cws_rego_module_args_doc}
class const ZeroTrustCwsRegoModuleArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,

  /// Name of the Rego module (unique per account)
  required final pulumi.Input<String> name,

  /// Library Rego source with a package beginning with "lib." Maximum 16384 UTF-8 bytes.
  required final pulumi.Input<String> regoSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'name': name,
      'regoSource': regoSource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      regoSource: pulumi.decodeInput(map['regoSource'], pulumi.decodeString),
    );
  }
}
