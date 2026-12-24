// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_dev_ops_pool_azure_devops_organization_organization.dart';
import 'get_managed_dev_ops_pool_azure_devops_organization_permission.dart';

class const GetManagedDevOpsPoolAzureDevopsOrganization({
  /// One or more `organization` blocks as defined below.
  required final pulumi.Input<
    List<GetManagedDevOpsPoolAzureDevopsOrganizationOrganization>
  >
  organizations,

  /// A `permission` block as defined below.
  required final pulumi.Input<
    List<GetManagedDevOpsPoolAzureDevopsOrganizationPermission>
  >
  permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizations':
          pulumi.Input.mapInputValue<
            List<GetManagedDevOpsPoolAzureDevopsOrganizationOrganization>,
            List<Map<String, dynamic>>
          >(
            organizations,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolAzureDevopsOrganizationOrganization,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'permissions':
          pulumi.Input.mapInputValue<
            List<GetManagedDevOpsPoolAzureDevopsOrganizationPermission>,
            List<Map<String, dynamic>>
          >(
            permissions,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolAzureDevopsOrganizationPermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizations: pulumi.decodeInput(
        map['organizations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolAzureDevopsOrganizationOrganization.fromMap,
        ),
      ),
      permissions: pulumi.decodeInput(
        map['permissions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolAzureDevopsOrganizationPermission.fromMap,
        ),
      ),
    );
  }
}
