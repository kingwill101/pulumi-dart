// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GcpUserAccessBindingScopedAccessSettingScopeClientScopeRestrictedClientApplication({
  /// The OAuth client ID of the application.
  final pulumi.Input<String?>? clientId,

  /// The name of the application. Example: "Cloud Console"
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'clientId': ?clientId, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
