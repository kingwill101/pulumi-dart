// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceUpdatesServiceUpdate({
  /// Whether the update will be applied after `recommendedApplyByDate`.
  required final pulumi.Input<bool> autoUpdateAfterRecommendedApplyByDate,

  /// Description of the update.
  required final pulumi.Input<String> description,

  /// Date the update will no longer be available.
  required final pulumi.Input<String> endDate,

  /// Engine this update applies to.
  required final pulumi.Input<String> engine,

  /// Engine version this update applies to.
  required final pulumi.Input<String> engineVersion,

  /// Estimated duration of update.
  required final pulumi.Input<String> estimatedUpdateTime,

  /// Name of the update.
  required final pulumi.Input<String> name,

  /// Date the update should be applied by.
  required final pulumi.Input<String> recommendedApplyByDate,

  /// Date the update was released.
  required final pulumi.Input<String> releaseDate,

  /// Severity of the update. One of `critical`, `important`, `medium`, or `low`.
  required final pulumi.Input<String> severity,

  /// Set of one or more Service Update statuses. Elements must be one of `available`, `cancelled`, or `expired`.
  required final pulumi.Input<String> status,

  /// Type of the update.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpdateAfterRecommendedApplyByDate':
          autoUpdateAfterRecommendedApplyByDate,
      'description': description,
      'endDate': endDate,
      'engine': engine,
      'engineVersion': engineVersion,
      'estimatedUpdateTime': estimatedUpdateTime,
      'name': name,
      'recommendedApplyByDate': recommendedApplyByDate,
      'releaseDate': releaseDate,
      'severity': severity,
      'status': status,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUpdateAfterRecommendedApplyByDate: pulumi.decodeInput(
        map['autoUpdateAfterRecommendedApplyByDate'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      endDate: pulumi.decodeInput(map['endDate'], pulumi.decodeString),
      engine: pulumi.decodeInput(map['engine'], pulumi.decodeString),
      engineVersion: pulumi.decodeInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      estimatedUpdateTime: pulumi.decodeInput(
        map['estimatedUpdateTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      recommendedApplyByDate: pulumi.decodeInput(
        map['recommendedApplyByDate'],
        pulumi.decodeString,
      ),
      releaseDate: pulumi.decodeInput(map['releaseDate'], pulumi.decodeString),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
