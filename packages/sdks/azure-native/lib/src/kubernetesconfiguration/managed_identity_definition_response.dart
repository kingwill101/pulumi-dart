// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameters to authenticate using a Managed Identity.
class const ManagedIdentityDefinitionResponse({
  /// The client Id for authenticating a Managed Identity.
  final pulumi.Input<String?>? clientId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clientId': ?clientId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
    );
  }
}
