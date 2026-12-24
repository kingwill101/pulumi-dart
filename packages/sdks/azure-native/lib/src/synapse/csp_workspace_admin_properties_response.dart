// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Initial workspace AAD admin properties for a CSP subscription
class const CspWorkspaceAdminPropertiesResponse({
  /// AAD object ID of initial workspace admin
  final pulumi.Input<String?>? initialWorkspaceAdminObjectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'initialWorkspaceAdminObjectId': ?initialWorkspaceAdminObjectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      initialWorkspaceAdminObjectId: pulumi.decodeOptionalInput(
        map['initialWorkspaceAdminObjectId'],
        pulumi.decodeString,
      ),
    );
  }
}
