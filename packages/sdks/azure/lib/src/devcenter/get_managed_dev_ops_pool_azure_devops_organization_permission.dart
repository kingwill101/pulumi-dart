// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_dev_ops_pool_azure_devops_organization_permission_administrator_account.dart';

class const GetManagedDevOpsPoolAzureDevopsOrganizationPermission({
  /// An `administratorAccount` block as defined below.
  required final pulumi.Input<
    List<
      GetManagedDevOpsPoolAzureDevopsOrganizationPermissionAdministratorAccount
    >
  >
  administratorAccounts,

  /// The type of Azure DevOps pool permission.
  required final pulumi.Input<String> kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorAccounts':
          pulumi.Input.mapInputValue<
            List<
              GetManagedDevOpsPoolAzureDevopsOrganizationPermissionAdministratorAccount
            >,
            List<Map<String, dynamic>>
          >(
            administratorAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolAzureDevopsOrganizationPermissionAdministratorAccount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind': kind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorAccounts: pulumi.decodeInput(
        map['administratorAccounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolAzureDevopsOrganizationPermissionAdministratorAccount
              .fromMap,
        ),
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
    );
  }
}
