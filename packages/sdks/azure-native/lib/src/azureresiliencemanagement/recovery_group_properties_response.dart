// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of the recovery orchestration group.
class const RecoveryGroupPropertiesResponse({
  /// A description of the recovery orchestration group.
  required final pulumi.Input<String> description,

  /// A unique id for the recovery orchestration group, which is a GUID.
  required final pulumi.Input<String> groupUniqueId,

  /// The order ID of the recovery orchestration group.
  required final pulumi.Input<int> orderId,

  /// Post-actions for the recovery orchestration group.
  final pulumi.Input<List<dynamic>?>? postActions,

  /// Pre-actions for the recovery orchestration group.
  final pulumi.Input<List<dynamic>?>? preActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'groupUniqueId': groupUniqueId,
      'orderId': orderId,
      'postActions': ?postActions,
      'preActions': ?preActions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      groupUniqueId: pulumi.decodeInput(
        map['groupUniqueId'],
        pulumi.decodeString,
      ),
      orderId: pulumi.decodeInput(map['orderId'], pulumi.decodeInt),
      postActions: pulumi.decodeOptionalInput(
        map['postActions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      preActions: pulumi.decodeOptionalInput(
        map['preActions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
