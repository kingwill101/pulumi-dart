// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWorkloadClassifier.
class const GetWorkloadClassifierResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The workload classifier context.
  final String? context,

  /// The workload classifier end time for classification.
  final String? endTime,

  /// Resource ID.
  final String? id,

  /// The workload classifier importance.
  final String? importance,

  /// The workload classifier label.
  final String? label,

  /// The workload classifier member name.
  final String? memberName,

  /// Resource name.
  final String? name,

  /// The workload classifier start time for classification.
  final String? startTime,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'context': ?context,
      'endTime': ?endTime,
      'id': ?id,
      'importance': ?importance,
      'label': ?label,
      'memberName': ?memberName,
      'name': ?name,
      'startTime': ?startTime,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      context: pulumi.decodeOptional(map['context'], pulumi.decodeString),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      importance: pulumi.decodeOptional(map['importance'], pulumi.decodeString),
      label: pulumi.decodeOptional(map['label'], pulumi.decodeString),
      memberName: pulumi.decodeOptional(map['memberName'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
