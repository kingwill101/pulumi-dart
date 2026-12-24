// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of OperationPreferences
class const OperationPreferences({
  /// Property failureToleranceCount
  final pulumi.Input<int?>? failureToleranceCount,

  /// Property failureTolerancePercentage
  final pulumi.Input<int?>? failureTolerancePercentage,

  /// Property maxConcurrentCount
  final pulumi.Input<int?>? maxConcurrentCount,

  /// Property maxConcurrentPercentage
  final pulumi.Input<int?>? maxConcurrentPercentage,

  /// The concurrency type of deploying StackSets operations in regions, could be in parallel or one region at a time
  final pulumi.Input<dynamic>? regionConcurrencyType,

  /// Property regionOrder
  final pulumi.Input<List<String>?>? regionOrder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failureToleranceCount': ?failureToleranceCount,
      'failureTolerancePercentage': ?failureTolerancePercentage,
      'maxConcurrentCount': ?maxConcurrentCount,
      'maxConcurrentPercentage': ?maxConcurrentPercentage,
      'regionConcurrencyType': ?regionConcurrencyType,
      'regionOrder': ?regionOrder,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
        (value) => value,
      ),
      regionOrder: pulumi.decodeOptionalInput(
        map['regionOrder'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
