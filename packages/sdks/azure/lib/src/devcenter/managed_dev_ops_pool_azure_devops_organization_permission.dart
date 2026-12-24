// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_dev_ops_pool_azure_devops_organization_permission_administrator_account.dart';

class const ManagedDevOpsPoolAzureDevopsOrganizationPermission({
  /// An `administratorAccount` block as defined below. This block is only valid when `kind` is set to `SpecificAccounts`. Changing this forces a new resource to be created.
  final pulumi.Input<
    ManagedDevOpsPoolAzureDevopsOrganizationPermissionAdministratorAccount?
  >?
  administratorAccount,

  /// Determines who has admin permissions to the Azure DevOps pool. Possible values are `Inherit` and `SpecificAccounts`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorAccount':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDevOpsPoolAzureDevopsOrganizationPermissionAdministratorAccount,
            Map<String, dynamic>
          >(administratorAccount, (value) => value.toMap()),
      'kind': kind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorAccount: pulumi.decodeOptionalObjectInput(
        map['administratorAccount'],
        ManagedDevOpsPoolAzureDevopsOrganizationPermissionAdministratorAccount
            .fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
    );
  }
}
