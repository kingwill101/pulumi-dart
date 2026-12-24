// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Backend pool service information
class const BackendPoolItemResponse({
  /// The unique ARM id of the backend entity. The ARM id should refer to an already existing backend entity.
  required final pulumi.Input<String> id,

  /// The priority of the backend entity in the backend pool. Must be between 0 and 100. It can be also null if the value not specified.
  final pulumi.Input<int?>? priority,

  /// The weight of the backend entity in the backend pool. Must be between 0 and 100. It can be also null if the value not specified.
  final pulumi.Input<int?>? weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'priority': ?priority,
      'weight': ?weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      weight: pulumi.decodeOptionalInput(map['weight'], pulumi.decodeInt),
    );
  }
}
