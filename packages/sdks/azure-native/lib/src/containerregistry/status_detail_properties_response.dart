// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The status detail properties of the connected registry.
class const StatusDetailPropertiesResponse({
  /// The code of the status.
  required final pulumi.Input<String> code,

  /// The correlation ID of the status.
  required final pulumi.Input<String> correlationId,

  /// The description of the status.
  required final pulumi.Input<String> description,

  /// The timestamp of the status.
  required final pulumi.Input<String> timestamp,

  /// The component of the connected registry corresponding to the status.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'correlationId': correlationId,
      'description': description,
      'timestamp': timestamp,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      correlationId: pulumi.decodeInput(
        map['correlationId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      timestamp: pulumi.decodeInput(map['timestamp'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
