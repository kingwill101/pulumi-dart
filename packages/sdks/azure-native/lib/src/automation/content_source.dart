// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content_hash.dart';

/// Definition of the content source.
class const ContentSource({
  /// Gets or sets the hash.
  final pulumi.Input<ContentHash?>? hash,

  /// Gets or sets the content source type.
  final pulumi.Input<dynamic>? type,

  /// Gets or sets the value of the content. This is based on the content source type.
  final pulumi.Input<String?>? value,

  /// Gets or sets the version of the content.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hash':
          ?pulumi.Input.mapOptionalInputValue<
            ContentHash,
            Map<String, dynamic>
          >(hash, (value) => value.toMap()),
      'type': ?type,
      'value': ?value,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hash: pulumi.decodeOptionalObjectInput(map['hash'], ContentHash.fromMap),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
