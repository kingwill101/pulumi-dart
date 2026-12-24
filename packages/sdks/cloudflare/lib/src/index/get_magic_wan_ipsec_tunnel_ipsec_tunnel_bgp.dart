// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMagicWanIpsecTunnelIpsecTunnelBgp({
  /// ASN used on the customer end of the BGP session
  required final pulumi.Input<int> customerAsn,

  /// ID of the BGP filter profile applied to routes advertised to the customer.
  required final pulumi.Input<String> exportFilterId,

  /// Prefixes in this list will be advertised to the customer device, in addition to the routes in the Magic routing table.
  required final pulumi.Input<List<String>> extraPrefixes,

  /// ID of the BGP filter profile applied to routes received from the customer.
  required final pulumi.Input<String> importFilterId,

  /// MD5 key to use for session authentication.
  required final pulumi.Input<String> md5Key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerAsn': customerAsn,
      'exportFilterId': exportFilterId,
      'extraPrefixes': extraPrefixes,
      'importFilterId': importFilterId,
      'md5Key': md5Key,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerAsn: pulumi.decodeInput(map['customerAsn'], pulumi.decodeInt),
      exportFilterId: pulumi.decodeInput(
        map['exportFilterId'],
        pulumi.decodeString,
      ),
      extraPrefixes: pulumi.decodeInput(
        map['extraPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      importFilterId: pulumi.decodeInput(
        map['importFilterId'],
        pulumi.decodeString,
      ),
      md5Key: pulumi.decodeInput(map['md5Key'], pulumi.decodeString),
    );
  }
}
