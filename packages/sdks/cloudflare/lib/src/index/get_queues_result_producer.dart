// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetQueuesResultProducer({
  required final pulumi.Input<String> bucketName,
  required final pulumi.Input<String> script,

  /// Available values: "worker", "r2Bucket".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'script': script,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      script: pulumi.decodeInput(map['script'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
