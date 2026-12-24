// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getBotnetFeedConfigAsn.
class const GetBotnetFeedConfigAsnResult({
  /// Identifier.
  final String? accountId,
  final int? asn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'asn': ?asn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      asn: pulumi.decodeOptional(map['asn'], pulumi.decodeInt),
    );
  }
}
