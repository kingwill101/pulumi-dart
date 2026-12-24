// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SqlTriggerGetPropertiesResponseResource({
  /// Body of the Trigger
  final pulumi.Input<String?>? body,

  /// A system generated property representing the resource etag required for optimistic concurrency control.
  required final pulumi.Input<String> etag,

  /// Name of the Cosmos DB SQL trigger
  required final pulumi.Input<String> id,

  /// A system generated property. A unique identifier.
  required final pulumi.Input<String> rid,

  /// The operation the trigger is associated with
  final pulumi.Input<String?>? triggerOperation,

  /// Type of the Trigger
  final pulumi.Input<String?>? triggerType,

  /// A system generated property that denotes the last updated timestamp of the resource.
  required final pulumi.Input<double> ts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'body': ?body,
      'etag': etag,
      'id': id,
      'rid': rid,
      'triggerOperation': ?triggerOperation,
      'triggerType': ?triggerType,
      'ts': ts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeOptionalInput(map['body'], pulumi.decodeString),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      rid: pulumi.decodeInput(map['rid'], pulumi.decodeString),
      triggerOperation: pulumi.decodeOptionalInput(
        map['triggerOperation'],
        pulumi.decodeString,
      ),
      triggerType: pulumi.decodeOptionalInput(
        map['triggerType'],
        pulumi.decodeString,
      ),
      ts: pulumi.decodeInput(map['ts'], pulumi.decodeNumber),
    );
  }
}
