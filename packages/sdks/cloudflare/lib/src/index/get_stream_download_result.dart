// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getStreamDownload.
class const GetStreamDownloadResult({
  /// Identifier.
  final String? accountId,

  /// A Cloudflare-generated unique identifier for a media item.
  final String? identifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'identifier': ?identifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      identifier: pulumi.decodeOptional(map['identifier'], pulumi.decodeString),
    );
  }
}
