// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets private link service connection state.
class const VaultPrivateLinkServiceConnectionStateResponse({
  /// Gets or sets actions required.
  required final pulumi.Input<String> actionsRequired,

  /// Gets or sets description.
  required final pulumi.Input<String> description,

  /// Gets or sets the status.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionsRequired': actionsRequired,
      'description': description,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionsRequired: pulumi.decodeInput(
        map['actionsRequired'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
