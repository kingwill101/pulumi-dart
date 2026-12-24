// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Test targets for a shard.
class const TestTargetsForShardResponse({
  /// Group of packages, classes, and/or test methods to be run for each shard. The targets need to be specified in AndroidJUnitRunner argument format. For example, "package com.my.packages" "class com.my.package.MyClass". The number of test_targets must be greater than 0.
  required final pulumi.Input<List<String>> testTargets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'testTargets': testTargets};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      testTargets: pulumi.decodeInput(
        map['testTargets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
