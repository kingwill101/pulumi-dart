// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The current state of a private endpoint connection.
class const PrivateLinkServiceConnectionState({
  /// Actions required for a private endpoint connection
  final pulumi.Input<String?>? actionsRequired,

  /// The description for the current state of a private endpoint connection
  final pulumi.Input<String?>? description,

  /// The status of a private endpoint connection
  required final pulumi.Input<dynamic> status,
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
      status: pulumi.decodeInput(map['status'], (value) => value),
    );
  }
}
