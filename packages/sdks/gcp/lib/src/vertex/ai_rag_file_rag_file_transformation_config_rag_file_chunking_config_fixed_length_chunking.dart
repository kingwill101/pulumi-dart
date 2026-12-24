// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiRagFileRagFileTransformationConfigRagFileChunkingConfigFixedLengthChunking({
  /// The overlap between chunks.
  final pulumi.Input<int?>? chunkOverlap,

  /// The size of the chunks.
  final pulumi.Input<int?>? chunkSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chunkOverlap': ?chunkOverlap,
      'chunkSize': ?chunkSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chunkOverlap: pulumi.decodeOptionalInput(
        map['chunkOverlap'],
        pulumi.decodeInt,
      ),
      chunkSize: pulumi.decodeOptionalInput(map['chunkSize'], pulumi.decodeInt),
    );
  }
}
