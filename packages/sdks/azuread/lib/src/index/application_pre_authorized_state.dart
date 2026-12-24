// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ApplicationPreAuthorized resources.
class const ApplicationPreAuthorizedState({
  /// The resource ID of the application for which permissions are being authorized. Changing this field forces a new resource to be created.
  final pulumi.Input<String?>? applicationId,

  /// The client ID of the application being authorized. Changing this field forces a new resource to be created.
  final pulumi.Input<String?>? authorizedClientId,

  /// A set of permission scope IDs required by the authorized application.
  final pulumi.Input<List<String>?>? permissionIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'authorizedClientId': ?authorizedClientId,
      'permissionIds': ?permissionIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      authorizedClientId: pulumi.decodeOptionalInput(
        map['authorizedClientId'],
        pulumi.decodeString,
      ),
      permissionIds: pulumi.decodeOptionalInput(
        map['permissionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
