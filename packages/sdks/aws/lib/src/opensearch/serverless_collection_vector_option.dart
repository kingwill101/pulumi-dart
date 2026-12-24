// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServerlessCollectionVectorOption({
  /// Status of serverless vector acceleration for the collection. One of `ENABLED`, `DISABLED`, or `ALLOWED`.
  required final pulumi.Input<String> serverlessVectorAcceleration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serverlessVectorAcceleration': serverlessVectorAcceleration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serverlessVectorAcceleration: pulumi.decodeInput(
        map['serverlessVectorAcceleration'],
        pulumi.decodeString,
      ),
    );
  }
}
