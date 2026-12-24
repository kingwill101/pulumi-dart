// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_assigned_properties_response.dart';

/// Managed identity properties.
class const IdentityPropertiesResponse({
  /// Managed service identity type.
  final pulumi.Input<String?>? type,

  /// User assigned identity properties.
  final pulumi.Input<UserAssignedPropertiesResponse?>? userAssigned,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': ?type,
      'userAssigned':
          ?pulumi.Input.mapOptionalInputValue<
            UserAssignedPropertiesResponse,
            Map<String, dynamic>
          >(userAssigned, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      userAssigned: pulumi.decodeOptionalObjectInput(
        map['userAssigned'],
        UserAssignedPropertiesResponse.fromMap,
      ),
    );
  }
}
