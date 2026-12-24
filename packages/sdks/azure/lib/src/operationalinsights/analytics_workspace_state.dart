// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytics_workspace_identity.dart';

/// Input properties used for looking up and filtering AnalyticsWorkspace resources.
class const AnalyticsWorkspaceState({
  /// Specifies if the log Analytics Workspace allows users accessing to data associated with the resources they have permission to view, without permission to workspace. Defaults to `true`.
  final pulumi.Input<bool?>? allowResourceOnlyPermissions,

  /// Is Customer Managed Storage mandatory for query management?
  final pulumi.Input<bool?>? cmkForQueryForced,

  /// The workspace daily quota for ingestion in GB. Defaults to `-1` (unlimited) if omitted.
  final pulumi.Input<double?>? dailyQuotaGb,

  /// The ID of the Data Collection Rule to use for this workspace.
  final pulumi.Input<String?>? dataCollectionRuleId,

  /// An `identity` block as defined below.
  final pulumi.Input<AnalyticsWorkspaceIdentity?>? identity,

  /// Whether to remove the data in the Log Analytics Workspace immediately after 30 days.
  final pulumi.Input<bool?>? immediateDataPurgeOn30DaysEnabled,

  /// Should the Log Analytics Workspace support ingestion over the Public Internet? Defaults to `true`.
  final pulumi.Input<bool?>? internetIngestionEnabled,

  /// Should the Log Analytics Workspace support querying over the Public Internet? Defaults to `true`.
  final pulumi.Input<bool?>? internetQueryEnabled,
  final pulumi.Input<bool?>? localAuthenticationDisabled,

  /// Specifies if the log Analytics workspace should allow local authentication methods in addition to Microsoft Entra (Azure AD). Defaults to `true`.
  final pulumi.Input<bool?>? localAuthenticationEnabled,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Log Analytics Workspace. Workspace name should include 4-63 letters, digits or '-'. The '-' shouldn't be the first or the last symbol. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The Primary shared key for the Log Analytics Workspace.
  final pulumi.Input<String?>? primarySharedKey,

  /// The capacity reservation level in GB for this workspace. Possible values are `100`, `200`, `300`, `400`, `500`, `1000`, `2000`, `5000`, `10000`, `25000`, and `50000`.
  ///
  /// &gt; **Note:** `reservationCapacityInGbPerDay` can only be used when the `sku` is set to `CapacityReservation`.
  final pulumi.Input<int?>? reservationCapacityInGbPerDay,

  /// The name of the resource group in which the Log Analytics workspace is created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The workspace data retention in days. Possible values are between `30` and `730`.
  final pulumi.Input<int?>? retentionInDays,

  /// The Secondary shared key for the Log Analytics Workspace.
  final pulumi.Input<String?>? secondarySharedKey,

  /// Specifies the SKU of the Log Analytics Workspace. Possible values are `PerGB2018`, `PerNode`, `Premium`, `Standalone`, `Standard`, `CapacityReservation`, `LACluster` and `Unlimited`. Defaults to `PerGB2018`.
  ///
  /// &gt; **Note:** `sku` should only be set to `LACluster` when the Log Analytics Workspace is linked to a Log Analytics Cluster. Additionally, `sku` cannot be modified while linked.
  ///
  /// &gt; **Note:** Changing `sku` forces a new Log Analytics Workspace to be created, except when changing between `PerGB2018` and `CapacityReservation`. Changing `sku` to `CapacityReservation` or changing `reservationCapacityInGbPerDay` to a higher tier will lead to a 31-days commitment period, during which the SKU cannot be changed to a lower one. Please refer to [official documentation](https://learn.microsoft.com/en-us/azure/azure-monitor/logs/cost-logs#commitment-tiers) for further information.
  ///
  /// &gt; **Note:** A new pricing model took effect on `2018-04-03`, which requires the SKU `PerGB2018`. If you've provisioned resources before this date you have the option of remaining with the previous Pricing SKU and using the other SKUs defined above. More information about [the Pricing SKUs is available at the following URI](https://aka.ms/PricingTierWarning).
  final pulumi.Input<String?>? sku,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The Workspace (or Customer) ID for the Log Analytics Workspace.
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowResourceOnlyPermissions': ?allowResourceOnlyPermissions,
      'cmkForQueryForced': ?cmkForQueryForced,
      'dailyQuotaGb': ?dailyQuotaGb,
      'dataCollectionRuleId': ?dataCollectionRuleId,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyticsWorkspaceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'immediateDataPurgeOn30DaysEnabled': ?immediateDataPurgeOn30DaysEnabled,
      'internetIngestionEnabled': ?internetIngestionEnabled,
      'internetQueryEnabled': ?internetQueryEnabled,
      'localAuthenticationDisabled': ?localAuthenticationDisabled,
      'localAuthenticationEnabled': ?localAuthenticationEnabled,
      'location': ?location,
      'name': ?name,
      'primarySharedKey': ?primarySharedKey,
      'reservationCapacityInGbPerDay': ?reservationCapacityInGbPerDay,
      'resourceGroupName': ?resourceGroupName,
      'retentionInDays': ?retentionInDays,
      'secondarySharedKey': ?secondarySharedKey,
      'sku': ?sku,
      'tags': ?tags,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowResourceOnlyPermissions: pulumi.decodeOptionalInput(
        map['allowResourceOnlyPermissions'],
        pulumi.decodeBool,
      ),
      cmkForQueryForced: pulumi.decodeOptionalInput(
        map['cmkForQueryForced'],
        pulumi.decodeBool,
      ),
      dailyQuotaGb: pulumi.decodeOptionalInput(
        map['dailyQuotaGb'],
        pulumi.decodeNumber,
      ),
      dataCollectionRuleId: pulumi.decodeOptionalInput(
        map['dataCollectionRuleId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        AnalyticsWorkspaceIdentity.fromMap,
      ),
      immediateDataPurgeOn30DaysEnabled: pulumi.decodeOptionalInput(
        map['immediateDataPurgeOn30DaysEnabled'],
        pulumi.decodeBool,
      ),
      internetIngestionEnabled: pulumi.decodeOptionalInput(
        map['internetIngestionEnabled'],
        pulumi.decodeBool,
      ),
      internetQueryEnabled: pulumi.decodeOptionalInput(
        map['internetQueryEnabled'],
        pulumi.decodeBool,
      ),
      localAuthenticationDisabled: pulumi.decodeOptionalInput(
        map['localAuthenticationDisabled'],
        pulumi.decodeBool,
      ),
      localAuthenticationEnabled: pulumi.decodeOptionalInput(
        map['localAuthenticationEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primarySharedKey: pulumi.decodeOptionalInput(
        map['primarySharedKey'],
        pulumi.decodeString,
      ),
      reservationCapacityInGbPerDay: pulumi.decodeOptionalInput(
        map['reservationCapacityInGbPerDay'],
        pulumi.decodeInt,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retentionInDays: pulumi.decodeOptionalInput(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
      secondarySharedKey: pulumi.decodeOptionalInput(
        map['secondarySharedKey'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
