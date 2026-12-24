// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CrawlerCatalogTarget({
  /// Name of the connection for an Amazon S3-backed Data Catalog table to be a target of the crawl when using a Catalog connection type paired with a `NETWORK` Connection type.
  final pulumi.Input<String?>? connectionName,

  /// Name of the Glue database to be synchronized.
  required final pulumi.Input<String> databaseName,

  /// Valid Amazon SQS ARN.
  final pulumi.Input<String?>? dlqEventQueueArn,

  /// Valid Amazon SQS ARN.
  final pulumi.Input<String?>? eventQueueArn,

  /// List of catalog tables to be synchronized.
  ///
  /// &gt; **Note:** `deletionBehavior` of catalog target doesn't support `DEPRECATE_IN_DATABASE`.
  ///
  /// &gt; **Note:** `configuration` for catalog target crawlers will have `{ ... "Grouping": { "TableGroupingPolicy": "CombineCompatibleSchemas"} }` by default.
  required final pulumi.Input<List<String>> tables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': ?connectionName,
      'databaseName': databaseName,
      'dlqEventQueueArn': ?dlqEventQueueArn,
      'eventQueueArn': ?eventQueueArn,
      'tables': tables,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeOptionalInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      dlqEventQueueArn: pulumi.decodeOptionalInput(
        map['dlqEventQueueArn'],
        pulumi.decodeString,
      ),
      eventQueueArn: pulumi.decodeOptionalInput(
        map['eventQueueArn'],
        pulumi.decodeString,
      ),
      tables: pulumi.decodeInput(
        map['tables'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
