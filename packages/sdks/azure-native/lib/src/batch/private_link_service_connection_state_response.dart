// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The private link service connection state of the private endpoint connection
class const PrivateLinkServiceConnectionStateResponse({
  /// Action required on the private connection state
  required final pulumi.Input<String> actionsRequired,

  /// Description of the private Connection state
  final pulumi.Input<String?>? description,

  /// The status of the Batch private endpoint connection
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionsRequired': actionsRequired,
      'description': ?description,
      'status': status,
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
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
