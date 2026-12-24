// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'asset_content_file_body.dart';

class const AssetContentFile({
  /// File content. See `body` Block below.
  required final pulumi.Input<AssetContentFileBody> body,

  /// JSON metadata for the file.
  final pulumi.Input<String?>? metadata,

  /// Path of the file within the asset.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'body':
          pulumi.Input.mapInputValue<
            AssetContentFileBody,
            Map<String, dynamic>
          >(body, (value) => value.toMap()),
      'metadata': ?metadata,
      'path': path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeObjectInput(map['body'], AssetContentFileBody.fromMap),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
