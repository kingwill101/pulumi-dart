// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_hash_response.dart';

/// Definition of the content source.
class const ContentSourceResponse({
  /// Gets or sets the hash.
  final pulumi.Input<ContentHashResponse?>? hash,

  /// Gets or sets the content source type.
  final pulumi.Input<String?>? type,

  /// Gets or sets the value of the content. This is based on the content source type.
  final pulumi.Input<String?>? value,

  /// Gets or sets the version of the content.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hash':
          ?pulumi.Input.mapOptionalInputValue<
            ContentHashResponse,
            Map<String, dynamic>
          >(hash, (value) => value.toMap()),
      'type': ?type,
      'value': ?value,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hash: pulumi.decodeOptionalObjectInput(
        map['hash'],
        ContentHashResponse.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
