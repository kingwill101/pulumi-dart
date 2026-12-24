// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CrawlerDynamodbTarget({
  /// Name of the DynamoDB table to crawl.
  required final pulumi.Input<String> path,

  /// Whether to scan all the records, or to sample rows from the table. Scanning all the records can take a long time when the table is not a high throughput table.  defaults to `true`.
  final pulumi.Input<bool?>? scanAll,

  /// Percentage of the configured read capacity units to use by the AWS Glue crawler. The valid values are null or a value between 0.1 to 1.5.
  final pulumi.Input<double?>? scanRate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'path': path,
      'scanAll': ?scanAll,
      'scanRate': ?scanRate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      scanAll: pulumi.decodeOptionalInput(map['scanAll'], pulumi.decodeBool),
      scanRate: pulumi.decodeOptionalInput(
        map['scanRate'],
        pulumi.decodeNumber,
      ),
    );
  }
}
