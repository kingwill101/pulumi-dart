// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listAppServicePlanHybridConnectionKeys.
class const ListAppServicePlanHybridConnectionKeysResult({
  /// Resource Id.
  final String? id,

  /// Kind of resource.
  final String? kind,

  /// Resource Name.
  final String? name,

  /// The name of the send key.
  final String? sendKeyName,

  /// The value of the send key.
  final String? sendKeyValue,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'sendKeyName': ?sendKeyName,
      'sendKeyValue': ?sendKeyValue,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sendKeyName: pulumi.decodeOptional(
        map['sendKeyName'],
        pulumi.decodeString,
      ),
      sendKeyValue: pulumi.decodeOptional(
        map['sendKeyValue'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
