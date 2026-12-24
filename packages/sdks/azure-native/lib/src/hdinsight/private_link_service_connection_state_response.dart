// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The private link service connection state.
class const PrivateLinkServiceConnectionStateResponse({
  /// Whether there is further actions.
  final pulumi.Input<String?>? actionsRequired,

  /// The optional description of the status.
  final pulumi.Input<String?>? description,

  /// The concrete private link service connection.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionsRequired': ?actionsRequired,
      'description': ?description,
      'status': status,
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
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
