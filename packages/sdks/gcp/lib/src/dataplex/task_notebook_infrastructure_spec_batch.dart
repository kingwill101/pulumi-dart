// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TaskNotebookInfrastructureSpecBatch({
  /// Total number of job executors. Executor Count should be between 2 and 100. [Default=2]
  final pulumi.Input<int?>? executorsCount,

  /// Max configurable executors. If maxExecutorsCount &gt; executorsCount, then auto-scaling is enabled. Max Executor Count should be between 2 and 1000. [Default=1000]
  final pulumi.Input<int?>? maxExecutorsCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executorsCount': ?executorsCount,
      'maxExecutorsCount': ?maxExecutorsCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executorsCount: pulumi.decodeOptionalInput(
        map['executorsCount'],
        pulumi.decodeInt,
      ),
      maxExecutorsCount: pulumi.decodeOptionalInput(
        map['maxExecutorsCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
