// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iotcentral_organization_organization_args_doc}
/// The set of arguments for Organization.
/// {@endtemplate}
/// {@macro pulumi_iotcentral_organization_organization_args_doc}
class const OrganizationArgs({
  /// Custom `displayName` for the organization.
  required final pulumi.Input<String> displayName,

  /// The application `id`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> iotcentralApplicationId,

  /// The ID of the organization. Changing this forces a new resource to be created.
  required final pulumi.Input<String> organizationId,

  /// The `organizationId` of the parent organization. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? parentOrganizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'iotcentralApplicationId': iotcentralApplicationId,
      'organizationId': organizationId,
      'parentOrganizationId': ?parentOrganizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      iotcentralApplicationId: pulumi.decodeInput(
        map['iotcentralApplicationId'],
        pulumi.decodeString,
      ),
      organizationId: pulumi.decodeInput(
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
