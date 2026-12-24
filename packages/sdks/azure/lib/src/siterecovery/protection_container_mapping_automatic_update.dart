// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProtectionContainerMappingAutomaticUpdate({
  /// The authentication type used for automation account. Possible values are `RunAsAccount` and `SystemAssignedIdentity`. Defaults to `SystemAssignedIdentity`.
  ///
  /// &gt; **Note:** `RunAsAccount` of `authenticationType` is deprecated and will retire on September 30, 2023. Details could be found [here](https://learn.microsoft.com/en-us/azure/automation/whats-new#support-for-run-as-accounts).
  final pulumi.Input<String?>? authenticationType,

  /// The automation account ID which holds the automatic update runbook and authenticates to Azure resources.
  ///
  /// &gt; **Note:** `automationAccountId` is required when `enabled` is specified.
  final pulumi.Input<String?>? automationAccountId,

  /// Should the Mobility service installed on Azure virtual machines be automatically updated. Defaults to `false`.
  ///
  /// &gt; **Note:** The setting applies to all Azure VMs protected in the same container. For more details see [this document](https://learn.microsoft.com/en-us/azure/site-recovery/azure-to-azure-autoupdate#enable-automatic-updates)
  final pulumi.Input<bool?>? enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationType': ?authenticationType,
      'automationAccountId': ?automationAccountId,
      'enabled': ?enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationType: pulumi.decodeOptionalInput(
        map['authenticationType'],
        pulumi.decodeString,
      ),
      automationAccountId: pulumi.decodeOptionalInput(
        map['automationAccountId'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
