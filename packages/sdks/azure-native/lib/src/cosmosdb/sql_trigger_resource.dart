// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Cosmos DB SQL trigger resource object
class const SqlTriggerResource({
  /// Body of the Trigger
  final pulumi.Input<String?>? body,

  /// Name of the Cosmos DB SQL trigger
  required final pulumi.Input<String> id,

  /// The operation the trigger is associated with
  final pulumi.Input<dynamic>? triggerOperation,

  /// Type of the Trigger
  final pulumi.Input<dynamic>? triggerType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'body': ?body,
      'id': id,
      'triggerOperation': ?triggerOperation,
      'triggerType': ?triggerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeOptionalInput(map['body'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      triggerOperation: pulumi.decodeOptionalInput(
        map['triggerOperation'],
        (value) => value,
      ),
      triggerType: pulumi.decodeOptionalInput(
        map['triggerType'],
        (value) => value,
      ),
    );
  }
}
