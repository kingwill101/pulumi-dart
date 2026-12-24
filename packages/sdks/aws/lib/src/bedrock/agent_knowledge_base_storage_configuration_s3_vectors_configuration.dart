// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentKnowledgeBaseStorageConfigurationS3VectorsConfiguration({
  /// ARN of the S3 Vectors index. Conflicts with `indexName` and `vectorBucketArn`.
  final pulumi.Input<String?>? indexArn,

  /// Name of the S3 Vectors index. Must be specified with `vectorBucketArn`. Conflicts with `indexArn`.
  final pulumi.Input<String?>? indexName,

  /// ARN of the S3 Vectors vector bucket. Must be specified with `indexName`. Conflicts with `indexArn`.
  final pulumi.Input<String?>? vectorBucketArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'indexArn': ?indexArn,
      'indexName': ?indexName,
      'vectorBucketArn': ?vectorBucketArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      indexArn: pulumi.decodeOptionalInput(
        map['indexArn'],
        pulumi.decodeString,
      ),
      indexName: pulumi.decodeOptionalInput(
        map['indexName'],
        pulumi.decodeString,
      ),
      vectorBucketArn: pulumi.decodeOptionalInput(
        map['vectorBucketArn'],
        pulumi.decodeString,
      ),
    );
  }
}
