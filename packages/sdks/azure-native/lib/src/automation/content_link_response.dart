// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_hash_response.dart';

/// Definition of the content link.
class const ContentLinkResponse({
  /// Gets or sets the hash.
  final pulumi.Input<ContentHashResponse?>? contentHash,

  /// Gets or sets the uri of content.
  final pulumi.Input<String?>? uri,

  /// Gets or sets the version of the content.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentHash':
          ?pulumi.Input.mapOptionalInputValue<
            ContentHashResponse,
            Map<String, dynamic>
          >(contentHash, (value) => value.toMap()),
      'uri': ?uri,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentHash: pulumi.decodeOptionalObjectInput(
        map['contentHash'],
        ContentHashResponse.fromMap,
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
