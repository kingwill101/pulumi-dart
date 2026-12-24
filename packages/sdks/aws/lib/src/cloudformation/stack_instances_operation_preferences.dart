// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StackInstancesOperationPreferences({
  /// How the concurrency level behaves during the operation execution. Valid values are `STRICT_FAILURE_TOLERANCE` and `SOFT_FAILURE_TOLERANCE`.
  final pulumi.Input<String?>? concurrencyMode,

  /// Number of accounts, per region, for which this operation can fail before CloudFormation stops the operation in that region.
  final pulumi.Input<int?>? failureToleranceCount,

  /// Percentage of accounts, per region, for which this stack operation can fail before CloudFormation stops the operation in that region.
  final pulumi.Input<int?>? failureTolerancePercentage,

  /// Maximum number of accounts in which to perform this operation at one time.
  final pulumi.Input<int?>? maxConcurrentCount,

  /// Maximum percentage of accounts in which to perform this operation at one time.
  final pulumi.Input<int?>? maxConcurrentPercentage,

  /// Concurrency type of deploying stack sets operations in regions, could be in parallel or one region at a time. Valid values are `SEQUENTIAL` and `PARALLEL`.
  final pulumi.Input<String?>? regionConcurrencyType,

  /// Order of the regions where you want to perform the stack operation.
  final pulumi.Input<List<String>?>? regionOrders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'concurrencyMode': ?concurrencyMode,
      'failureToleranceCount': ?failureToleranceCount,
      'failureTolerancePercentage': ?failureTolerancePercentage,
      'maxConcurrentCount': ?maxConcurrentCount,
      'maxConcurrentPercentage': ?maxConcurrentPercentage,
      'regionConcurrencyType': ?regionConcurrencyType,
      'regionOrders': ?regionOrders,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      concurrencyMode: pulumi.decodeOptionalInput(
        map['concurrencyMode'],
        pulumi.decodeString,
      ),
      failureToleranceCount: pulumi.decodeOptionalInput(
        map['failureToleranceCount'],
        pulumi.decodeInt,
      ),
      failureTolerancePercentage: pulumi.decodeOptionalInput(
        map['failureTolerancePercentage'],
        pulumi.decodeInt,
      ),
      maxConcurrentCount: pulumi.decodeOptionalInput(
        map['maxConcurrentCount'],
        pulumi.decodeInt,
      ),
      maxConcurrentPercentage: pulumi.decodeOptionalInput(
        map['maxConcurrentPercentage'],
        pulumi.decodeInt,
      ),
      regionConcurrencyType: pulumi.decodeOptionalInput(
        map['regionConcurrencyType'],
        pulumi.decodeString,
      ),
      regionOrders: pulumi.decodeOptionalInput(
        map['regionOrders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
