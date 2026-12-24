// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TriggerPredicateCondition({
  /// Condition crawl state. Currently, the values supported are `RUNNING`, `SUCCEEDED`, `CANCELLED`, and `FAILED`. If this is specified, `crawlerName` must also be specified. Conflicts with `state`.
  final pulumi.Input<String?>? crawlState,

  /// Name of the crawler to watch. If this is specified, `crawlState` must also be specified. Conflicts with `jobName`.
  final pulumi.Input<String?>? crawlerName,

  /// Name of the job to watch. If this is specified, `state` must also be specified. Conflicts with `crawlerName`.
  final pulumi.Input<String?>? jobName,

  /// Logical operator. Defaults to `EQUALS`.
  final pulumi.Input<String?>? logicalOperator,

  /// Condition job state. Currently, the values supported are `SUCCEEDED`, `STOPPED`, `TIMEOUT` and `FAILED`. If this is specified, `jobName` must also be specified. Conflicts with `crawlerState`.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crawlState': ?crawlState,
      'crawlerName': ?crawlerName,
      'jobName': ?jobName,
      'logicalOperator': ?logicalOperator,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crawlState: pulumi.decodeOptionalInput(
        map['crawlState'],
        pulumi.decodeString,
      ),
      crawlerName: pulumi.decodeOptionalInput(
        map['crawlerName'],
        pulumi.decodeString,
      ),
      jobName: pulumi.decodeOptionalInput(map['jobName'], pulumi.decodeString),
      logicalOperator: pulumi.decodeOptionalInput(
        map['logicalOperator'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
