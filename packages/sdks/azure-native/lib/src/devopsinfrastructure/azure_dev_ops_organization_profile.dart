// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_dev_ops_permission_profile.dart';
import 'organization.dart';

/// Azure DevOps organization profile
class const AzureDevOpsOrganizationProfile({
  /// Discriminator property for OrganizationProfile.
  /// Expected value is 'AzureDevOps'.
  required final pulumi.Input<String> kind,

  /// The list of Azure DevOps organizations the pool should be present in.
  required final pulumi.Input<List<Organization>> organizations,

  /// The type of permission which determines which accounts are admins on the Azure DevOps pool.
  final pulumi.Input<AzureDevOpsPermissionProfile?>? permissionProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'organizations':
          pulumi.Input.mapInputValue<
            List<Organization>,
            List<Map<String, dynamic>>
          >(
            organizations,
            (value) =>
                pulumi.Input.encodeList<Organization, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'permissionProfile':
          ?pulumi.Input.mapOptionalInputValue<
            AzureDevOpsPermissionProfile,
            Map<String, dynamic>
          >(permissionProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      organizations: pulumi.decodeInput(
        map['organizations'],
        (value) => pulumi.decodeObjectList(value, Organization.fromMap),
      ),
      permissionProfile: pulumi.decodeOptionalObjectInput(
        map['permissionProfile'],
        AzureDevOpsPermissionProfile.fromMap,
      ),
    );
  }
}
