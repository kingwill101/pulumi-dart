// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWorkloadGroup.
class const GetWorkloadGroupResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource ID.
  final String? id,

  /// The workload group importance level.
  final String? importance,

  /// The workload group cap percentage resource.
  final int? maxResourcePercent,

  /// The workload group request maximum grant percentage.
  final double? maxResourcePercentPerRequest,

  /// The workload group minimum percentage resource.
  final int? minResourcePercent,

  /// The workload group request minimum grant percentage.
  final double? minResourcePercentPerRequest,

  /// Resource name.
  final String? name,

  /// The workload group query execution timeout.
  final int? queryExecutionTimeout,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'importance': ?importance,
      'maxResourcePercent': ?maxResourcePercent,
      'maxResourcePercentPerRequest': ?maxResourcePercentPerRequest,
      'minResourcePercent': ?minResourcePercent,
      'minResourcePercentPerRequest': ?minResourcePercentPerRequest,
      'name': ?name,
      'queryExecutionTimeout': ?queryExecutionTimeout,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      importance: pulumi.decodeOptional(map['importance'], pulumi.decodeString),
      maxResourcePercent: pulumi.decodeOptional(
        map['maxResourcePercent'],
        pulumi.decodeInt,
      ),
      maxResourcePercentPerRequest: pulumi.decodeOptional(
        map['maxResourcePercentPerRequest'],
        pulumi.decodeNumber,
      ),
      minResourcePercent: pulumi.decodeOptional(
        map['minResourcePercent'],
        pulumi.decodeInt,
      ),
      minResourcePercentPerRequest: pulumi.decodeOptional(
        map['minResourcePercentPerRequest'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      queryExecutionTimeout: pulumi.decodeOptional(
        map['queryExecutionTimeout'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
