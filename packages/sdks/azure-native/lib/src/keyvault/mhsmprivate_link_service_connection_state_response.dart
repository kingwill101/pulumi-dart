// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An object that represents the approval state of the private link connection.
class const MHSMPrivateLinkServiceConnectionStateResponse({
  /// A message indicating if changes on the service provider require any updates on the consumer.
  final pulumi.Input<String?>? actionsRequired,

  /// The reason for approval or rejection.
  final pulumi.Input<String?>? description,

  /// Indicates whether the connection has been approved, rejected or removed by the key vault owner.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionsRequired': ?actionsRequired,
      'description': ?description,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionsRequired: pulumi.decodeOptionalInput(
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
