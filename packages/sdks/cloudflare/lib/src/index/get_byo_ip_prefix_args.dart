// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_byo_ip_prefix_get_byo_ip_prefix_args_doc}
/// Arguments for getByoIpPrefix.
/// {@endtemplate}
/// {@macro pulumi_index_get_byo_ip_prefix_get_byo_ip_prefix_args_doc}
class const GetByoIpPrefixArgs({
  /// Identifier of a Cloudflare account.
  final pulumi.Input<String?>? accountId,

  /// Identifier of an IP Prefix.
  required final pulumi.Input<String> prefixId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'prefixId': prefixId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      prefixId: pulumi.decodeInput(map['prefixId'], pulumi.decodeString),
    );
  }
}
