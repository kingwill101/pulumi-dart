// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_dev_ops_pool_azure_devops_organization_organization.dart';
import 'managed_dev_ops_pool_azure_devops_organization_permission.dart';

class const ManagedDevOpsPoolAzureDevopsOrganization({
  /// One or more `organization` blocks as defined below.
  required final pulumi.Input<
    List<ManagedDevOpsPoolAzureDevopsOrganizationOrganization>
  >
  organizations,

  /// A `permission` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<ManagedDevOpsPoolAzureDevopsOrganizationPermission?>?
  permission,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizations':
          pulumi.Input.mapInputValue<
            List<ManagedDevOpsPoolAzureDevopsOrganizationOrganization>,
            List<Map<String, dynamic>>
          >(
            organizations,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedDevOpsPoolAzureDevopsOrganizationOrganization,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'permission':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDevOpsPoolAzureDevopsOrganizationPermission,
            Map<String, dynamic>
          >(permission, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizations: pulumi.decodeInput(
        map['organizations'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedDevOpsPoolAzureDevopsOrganizationOrganization.fromMap,
        ),
      ),
      permission: pulumi.decodeOptionalObjectInput(
        map['permission'],
        ManagedDevOpsPoolAzureDevopsOrganizationPermission.fromMap,
      ),
    );
  }
}
