// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// State of the Private Link Service connection.
class const RemotePrivateLinkServiceConnectionStateResponse({
  /// Human-friendly description of required actions.
  required final pulumi.Input<String> actionsRequired,

  /// Human-friendly description.
  required final pulumi.Input<String> description,

  /// State of Private Link Connection.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionsRequired': actionsRequired,
      'description': description,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionsRequired: pulumi.decodeInput(
        map['actionsRequired'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
