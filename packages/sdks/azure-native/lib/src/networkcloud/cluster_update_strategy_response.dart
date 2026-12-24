// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class ClusterUpdateStrategyResponse {
  /// The maximum number of worker nodes that can be offline within the increment of update, e.g., rack-by-rack.
  /// Limited by the maximum number of machines in the increment. Defaults to the whole increment size.
  final pulumi.Input<double?>? maxUnavailable;

  /// The mode of operation for runtime protection.
  final pulumi.Input<String> strategyType;

  /// Selection of how the threshold should be evaluated.
  final pulumi.Input<String> thresholdType;

  /// The numeric threshold value.
  final pulumi.Input<double> thresholdValue;

  /// The time to wait between the increments of update defined by the strategy.
  final pulumi.Input<double?>? waitTimeMinutes;

  /// Creates a new [ClusterUpdateStrategyResponse].
  /// [maxUnavailable] The maximum number of worker nodes that can be offline within the increment of update, e.g., rack-by-rack.
  /// [strategyType] The mode of operation for runtime protection.
  /// [thresholdType] Selection of how the threshold should be evaluated.
  /// [thresholdValue] The numeric threshold value.
  /// [waitTimeMinutes] The time to wait between the increments of update defined by the strategy.
  new({
    this.maxUnavailable,
    required this.strategyType,
    required this.thresholdType,
    required this.thresholdValue,
    pulumi.Input<double?>? waitTimeMinutes,
  }) : waitTimeMinutes = waitTimeMinutes ?? pulumi.Input.fromValue(15);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxUnavailable': ?maxUnavailable,
      'strategyType': strategyType,
      'thresholdType': thresholdType,
      'thresholdValue': thresholdValue,
      'waitTimeMinutes': ?waitTimeMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxUnavailable: pulumi.decodeOptionalInput(
        map['maxUnavailable'],
        pulumi.decodeNumber,
      ),
      strategyType: pulumi.decodeInput(
        map['strategyType'],
        pulumi.decodeString,
      ),
      thresholdType: pulumi.decodeInput(
        map['thresholdType'],
        pulumi.decodeString,
      ),
      thresholdValue: pulumi.decodeInput(
        map['thresholdValue'],
        pulumi.decodeNumber,
      ),
      waitTimeMinutes: pulumi.decodeOptionalInput(
        map['waitTimeMinutes'],
        pulumi.decodeNumber,
      ),
    );
  }
}
