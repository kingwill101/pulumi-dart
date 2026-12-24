// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The identity management.
class const ResourceTypeRegistrationPropertiesIdentityManagementResponse({
  /// The application id.
  final pulumi.Input<String?>? applicationId,

  /// The application ids.
  final pulumi.Input<List<String>?>? applicationIds,

  /// The delegation app ids.
  final pulumi.Input<List<String>?>? delegationAppIds,

  /// The type.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'applicationIds': ?applicationIds,
      'delegationAppIds': ?delegationAppIds,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      applicationIds: pulumi.decodeOptionalInput(
        map['applicationIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      delegationAppIds: pulumi.decodeOptionalInput(
        map['delegationAppIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
