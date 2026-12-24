// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CrawlerIcebergTarget({
  /// Name of the connection to use to connect to the Iceberg target.
  final pulumi.Input<String?>? connectionName,

  /// List of glob patterns used to exclude from the crawl.
  final pulumi.Input<List<String>?>? exclusions,

  /// Maximum depth of Amazon S3 paths that the crawler can traverse to discover the Iceberg metadata folder in your Amazon S3 path. Used to limit the crawler run time. Valid values are between `1` and `20`.
  required final pulumi.Input<int> maximumTraversalDepth,

  /// One or more Amazon S3 paths that contains Iceberg metadata folders as s3://bucket/prefix.
  required final pulumi.Input<List<String>> paths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': ?connectionName,
      'exclusions': ?exclusions,
      'maximumTraversalDepth': maximumTraversalDepth,
      'paths': paths,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeOptionalInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      exclusions: pulumi.decodeOptionalInput(
        map['exclusions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maximumTraversalDepth: pulumi.decodeInput(
        map['maximumTraversalDepth'],
        pulumi.decodeInt,
      ),
      paths: pulumi.decodeInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
