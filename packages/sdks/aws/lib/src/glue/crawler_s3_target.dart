// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CrawlerS3Target({
  /// Name of a connection which allows crawler to access data in S3 within a VPC.
  final pulumi.Input<String?>? connectionName,

  /// ARN of the dead-letter SQS queue.
  final pulumi.Input<String?>? dlqEventQueueArn,

  /// ARN of the SQS queue to receive S3 notifications from.
  final pulumi.Input<String?>? eventQueueArn,

  /// List of glob patterns used to exclude from the crawl.
  final pulumi.Input<List<String>?>? exclusions,

  /// Path to the Amazon S3 target.
  required final pulumi.Input<String> path,

  /// Sets the number of files in each leaf folder to be crawled when crawling sample files in a dataset. If not set, all the files are crawled. A valid value is an integer between 1 and 249.
  final pulumi.Input<int?>? sampleSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionName': ?connectionName,
      'dlqEventQueueArn': ?dlqEventQueueArn,
      'eventQueueArn': ?eventQueueArn,
      'exclusions': ?exclusions,
      'path': path,
      'sampleSize': ?sampleSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionName: pulumi.decodeOptionalInput(
        map['connectionName'],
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
      exclusions: pulumi.decodeOptionalInput(
        map['exclusions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      sampleSize: pulumi.decodeOptionalInput(
        map['sampleSize'],
        pulumi.decodeInt,
      ),
    );
  }
}
