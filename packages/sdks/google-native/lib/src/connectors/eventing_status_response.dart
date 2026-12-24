// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// EventingStatus indicates the state of eventing.
class const EventingStatusResponse({
  /// Description of error if State is set to "ERROR".
  required final pulumi.Input<String> description,

  /// State.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': description, 'state': state};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
