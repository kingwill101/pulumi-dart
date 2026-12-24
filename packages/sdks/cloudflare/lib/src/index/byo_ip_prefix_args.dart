// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_byo_ip_prefix_byo_ip_prefix_args_doc}
/// The set of arguments for ByoIpPrefix.
/// {@endtemplate}
/// {@macro pulumi_index_byo_ip_prefix_byo_ip_prefix_args_doc}
class const ByoIpPrefixArgs({
  /// Identifier of a Cloudflare account.
  required final pulumi.Input<String> accountId,

  /// Autonomous System Number (ASN) the prefix will be advertised under. Use 13335 for Cloudflare's ASN, or your own ASN as an integer without the AS prefix. The IRR route and RPKI ROA must authorize this ASN.
  required final pulumi.Input<int> asn,

  /// IP Prefix in Classless Inter-Domain Routing format.
  required final pulumi.Input<String> cidr,

  /// Whether Cloudflare is allowed to generate the LOA document on behalf of the prefix owner.
  final pulumi.Input<bool?>? delegateLoaCreation,

  /// Description of the prefix.
  final pulumi.Input<String?>? description,

  /// Identifier for the uploaded LOA document.
  final pulumi.Input<String?>? loaDocumentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'asn': asn,
      'cidr': cidr,
      'delegateLoaCreation': ?delegateLoaCreation,
      'description': ?description,
      'loaDocumentId': ?loaDocumentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      asn: pulumi.decodeInput(map['asn'], pulumi.decodeInt),
      cidr: pulumi.decodeInput(map['cidr'], pulumi.decodeString),
      delegateLoaCreation: pulumi.decodeOptionalInput(
        map['delegateLoaCreation'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      loaDocumentId: pulumi.decodeOptionalInput(
        map['loaDocumentId'],
        pulumi.decodeString,
      ),
    );
  }
}
