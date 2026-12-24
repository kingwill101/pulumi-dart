// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents Private link service connection state.
class const PrivateLinkServiceConnectionStateResponse({
  /// Gets or sets actions required.
  final pulumi.Input<String?>? actionsRequired,

  /// Gets or sets description.
  final pulumi.Input<String?>? description,

  /// Gets or sets the status.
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
