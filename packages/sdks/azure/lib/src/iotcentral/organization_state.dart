// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Organization resources.
class const OrganizationState({
  /// Custom `displayName` for the organization.
  final pulumi.Input<String?>? displayName,

  /// The application `id`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? iotcentralApplicationId,

  /// The ID of the organization. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? organizationId,

  /// The `organizationId` of the parent organization. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? parentOrganizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'iotcentralApplicationId': ?iotcentralApplicationId,
      'organizationId': ?organizationId,
      'parentOrganizationId': ?parentOrganizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      iotcentralApplicationId: pulumi.decodeOptionalInput(
        map['iotcentralApplicationId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      parentOrganizationId: pulumi.decodeOptionalInput(
        map['parentOrganizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
