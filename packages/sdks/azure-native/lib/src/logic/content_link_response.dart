// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_hash_response.dart';

/// The content link.
class const ContentLinkResponse({
  /// The content hash.
  required final pulumi.Input<ContentHashResponse> contentHash,

  /// The content size.
  required final pulumi.Input<double> contentSize,

  /// The content version.
  required final pulumi.Input<String> contentVersion,

  /// The metadata.
  required final pulumi.Input<dynamic> metadata,

  /// The content link URI.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentHash':
          pulumi.Input.mapInputValue<ContentHashResponse, Map<String, dynamic>>(
            contentHash,
            (value) => value.toMap(),
          ),
      'contentSize': contentSize,
      'contentVersion': contentVersion,
      'metadata': metadata,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentHash: pulumi.decodeObjectInput(
        map['contentHash'],
        ContentHashResponse.fromMap,
      ),
      contentSize: pulumi.decodeInput(map['contentSize'], pulumi.decodeNumber),
      contentVersion: pulumi.decodeInput(
        map['contentVersion'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeInput(map['metadata'], (value) => value),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
