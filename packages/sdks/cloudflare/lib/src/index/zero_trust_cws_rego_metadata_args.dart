// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_cws_rego_metadata_zero_trust_cws_rego_metadata_args_doc}
/// The set of arguments for ZeroTrustCwsRegoMetadata.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_cws_rego_metadata_zero_trust_cws_rego_metadata_args_doc}
class const ZeroTrustCwsRegoMetadataArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<String> data,

  /// Unique Rego import path in the form metadata.\n\n, with one alphanumeric or underscore segment. Reference it as data.\n\n.
  required final pulumi.Input<String> importPath,

  /// Name of the rego metadata document (unique per account)
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'data': data,
      'importPath': importPath,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      data: pulumi.decodeInput(map['data'], pulumi.decodeString),
      importPath: pulumi.decodeInput(map['importPath'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
