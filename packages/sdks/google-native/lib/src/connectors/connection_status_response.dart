// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ConnectionStatus indicates the state of the connection.
class const ConnectionStatusResponse({
  /// Description.
  required final pulumi.Input<String> description,

  /// State.
  required final pulumi.Input<String> state,

  /// Status provides detailed information for the state.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'state': state,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
