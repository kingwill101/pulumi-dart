// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// EventSubscription Status denotes the status of the EventSubscription resource.
class const EventSubscriptionStatusResponse({
  /// Description of the state.
  required final pulumi.Input<String> description,

  /// State of Event Subscription resource.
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
