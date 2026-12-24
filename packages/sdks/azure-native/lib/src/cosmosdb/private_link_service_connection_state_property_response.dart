// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Connection State of the Private Endpoint Connection.
class const PrivateLinkServiceConnectionStatePropertyResponse({
  /// Any action that is required beyond basic workflow (approve/ reject/ disconnect)
  required final pulumi.Input<String> actionsRequired,

  /// The private link service connection description.
  final pulumi.Input<String?>? description,

  /// The private link service connection status.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionsRequired': actionsRequired,
      'description': ?description,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionsRequired: pulumi.decodeInput(
        map['actionsRequired'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
