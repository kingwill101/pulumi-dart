// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The connection state.
class const RegistryPrivateLinkServiceConnectionStateResponse({
  /// Some RP chose "None". Other RPs use this for region expansion.
  final pulumi.Input<String?>? actionsRequired,

  /// User-defined message that, per NRP doc, may be used for approval-related message.
  final pulumi.Input<String?>? description,

  /// Connection status of the service consumer with the service provider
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
