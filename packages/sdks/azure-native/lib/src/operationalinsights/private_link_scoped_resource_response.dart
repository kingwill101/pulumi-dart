// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The private link scope resource reference.
class const PrivateLinkScopedResourceResponse({
  /// The full resource Id of the private link scope resource.
  final pulumi.Input<String?>? resourceId,

  /// The private link scope unique Identifier.
  final pulumi.Input<String?>? scopeId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceId': ?resourceId, 'scopeId': ?scopeId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      scopeId: pulumi.decodeOptionalInput(map['scopeId'], pulumi.decodeString),
    );
  }
}
