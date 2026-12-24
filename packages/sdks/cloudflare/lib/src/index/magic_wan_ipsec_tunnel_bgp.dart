// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MagicWanIpsecTunnelBgp({
  /// ASN used on the customer end of the BGP session
  required final pulumi.Input<int> customerAsn,

  /// UUID of the BGP filter profile to apply to routes advertised by Cloudflare.
  final pulumi.Input<String?>? exportFilterId,

  /// Prefixes in this list will be advertised to the customer device, in addition to the routes in the Magic routing table.
  final pulumi.Input<List<String>?>? extraPrefixes,

  /// UUID of the BGP filter profile to apply to routes advertised to Cloudflare.
  final pulumi.Input<String?>? importFilterId,

  /// MD5 key to use for session authentication.
  final pulumi.Input<String?>? md5Key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerAsn': customerAsn,
      'exportFilterId': ?exportFilterId,
      'extraPrefixes': ?extraPrefixes,
      'importFilterId': ?importFilterId,
      'md5Key': ?md5Key,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerAsn: pulumi.decodeInput(map['customerAsn'], pulumi.decodeInt),
      exportFilterId: pulumi.decodeOptionalInput(
        map['exportFilterId'],
        pulumi.decodeString,
      ),
      extraPrefixes: pulumi.decodeOptionalInput(
        map['extraPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      importFilterId: pulumi.decodeOptionalInput(
        map['importFilterId'],
        pulumi.decodeString,
      ),
      md5Key: pulumi.decodeOptionalInput(map['md5Key'], pulumi.decodeString),
    );
  }
}
