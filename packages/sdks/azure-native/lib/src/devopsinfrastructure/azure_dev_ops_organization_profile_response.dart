// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_dev_ops_permission_profile_response.dart';
import 'organization_response.dart';

/// Azure DevOps organization profile
class const AzureDevOpsOrganizationProfileResponse({
  /// Discriminator property for OrganizationProfile.
  /// Expected value is 'AzureDevOps'.
  required final pulumi.Input<String> kind,

  /// The list of Azure DevOps organizations the pool should be present in.
  required final pulumi.Input<List<OrganizationResponse>> organizations,

  /// The type of permission which determines which accounts are admins on the Azure DevOps pool.
  final pulumi.Input<AzureDevOpsPermissionProfileResponse?>? permissionProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'organizations':
          pulumi.Input.mapInputValue<
            List<OrganizationResponse>,
            List<Map<String, dynamic>>
          >(
            organizations,
            (value) =>
                pulumi.Input.encodeList<
                  OrganizationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'permissionProfile':
          ?pulumi.Input.mapOptionalInputValue<
            AzureDevOpsPermissionProfileResponse,
            Map<String, dynamic>
          >(permissionProfile, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      organizations: pulumi.decodeInput(
        map['organizations'],
        (value) => pulumi.decodeObjectList(value, OrganizationResponse.fromMap),
      ),
      permissionProfile: pulumi.decodeOptionalObjectInput(
        map['permissionProfile'],
        AzureDevOpsPermissionProfileResponse.fromMap,
      ),
    );
  }
}
