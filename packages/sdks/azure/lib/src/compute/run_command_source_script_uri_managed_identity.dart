// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RunCommandSourceScriptUriManagedIdentity({
  /// The client ID of the managed identity.
  final pulumi.Input<String?>? clientId,

  /// The object ID of the managed identity.
  final pulumi.Input<String?>? objectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clientId': ?clientId, 'objectId': ?objectId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
    );
  }
}
