// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TopicRuleErrorActionElasticsearch({
  /// The endpoint of your Elasticsearch domain.
  required final pulumi.Input<String> endpoint,

  /// The unique identifier for the document you are storing.
  required final pulumi.Input<String> id,

  /// The Elasticsearch index where you want to store your data.
  required final pulumi.Input<String> index,

  /// The IAM role ARN that has access to Elasticsearch.
  required final pulumi.Input<String> roleArn,

  /// The type of document you are storing.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': endpoint,
      'id': id,
      'index': index,
      'roleArn': roleArn,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      index: pulumi.decodeInput(map['index'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
