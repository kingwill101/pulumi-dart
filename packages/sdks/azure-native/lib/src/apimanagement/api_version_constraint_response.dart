// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Control Plane Apis version constraint for the API Management service.
class const ApiVersionConstraintResponse({
  /// Limit control plane API calls to API Management service with version equal to or newer than this value.
  final pulumi.Input<String?>? minApiVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'minApiVersion': ?minApiVersion};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minApiVersion: pulumi.decodeOptionalInput(
        map['minApiVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
