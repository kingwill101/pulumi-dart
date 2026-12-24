// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TopicMessageTransformCompression({
  /// Specifies the compression algorithm to use.
  /// Possible values include `ZLIB`.
  /// See [CompressionAlgorithm](https://cloud.google.com/pubsub/docs/reference/rest/v1/projects.topics#CompressionAlgorithm) for allowed values.
  required final pulumi.Input<String> compressionAlgorithm,

  /// Specifies whether to compress or decompress the message.
  /// Possible values are: `COMPRESS`, `DECOMPRESS`.
  required final pulumi.Input<String> compressionMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compressionAlgorithm': compressionAlgorithm,
      'compressionMode': compressionMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compressionAlgorithm: pulumi.decodeInput(
        map['compressionAlgorithm'],
        pulumi.decodeString,
      ),
      compressionMode: pulumi.decodeInput(
        map['compressionMode'],
        pulumi.decodeString,
      ),
    );
  }
}
