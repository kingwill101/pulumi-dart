// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PrivateLinkScopedResourceResponse({
  /// The resourceId of the Azure Monitor Private Link Scope Scoped Resource through which this DCE is associated with a Azure Monitor Private Link Scope.
  final pulumi.Input<String?>? resourceId,

  /// The immutableId of the Azure Monitor Private Link Scope Resource to which the association is.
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
