// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Insights resources.
class const InsightsState({
  /// The App ID associated with this Application Insights component.
  final pulumi.Input<String?>? appId,

  /// Specifies the type of Application Insights to create. Valid values are `ios` for _iOS_, `java` for _Java web_, `MobileCenter` for _App Center_, `Node.JS` for _Node.js_, `other` for _General_, `phone` for _Windows Phone_, `store` for _Windows Store_ and `web` for _ASP.NET_. Please note these values are case sensitive; unmatched values are treated as _ASP.NET_ by Azure. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? applicationType,

  /// The Connection String for this Application Insights component. (Sensitive)
  final pulumi.Input<String?>? connectionString,

  /// Specifies the Application Insights component daily data volume cap in GB. Defaults to `100`.
  final pulumi.Input<double?>? dailyDataCapInGb,
  final pulumi.Input<bool?>? dailyDataCapNotificationsDisabled,

  /// Whether a notification email will be sent when the daily data volume cap is met. Defaults to `true`.
  final pulumi.Input<bool?>? dailyDataCapNotificationsEnabled,
  final pulumi.Input<bool?>? disableIpMasking,

  /// Should the Application Insights component force users to create their own storage account for profiling? Defaults to `false`.
  final pulumi.Input<bool?>? forceCustomerStorageForProfiler,

  /// The Instrumentation Key for this Application Insights component. (Sensitive)
  final pulumi.Input<String?>? instrumentationKey,

  /// Should the Application Insights component support ingestion over the Public Internet? Defaults to `true`.
  final pulumi.Input<bool?>? internetIngestionEnabled,

  /// Should the Application Insights component support querying over the Public Internet? Defaults to `true`.
  final pulumi.Input<bool?>? internetQueryEnabled,

  /// By default the real client IP is masked as `0.0.0.0` in the logs. Set this argument to `false` to disable masking and log the real client IP. Defaults to `true`.
  final pulumi.Input<bool?>? ipMaskingEnabled,
  final pulumi.Input<bool?>? localAuthenticationDisabled,

  /// Whether Non-Azure AD based Auth is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? localAuthenticationEnabled,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Application Insights component. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which to create the Application Insights component. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// Specifies the retention period in days. Possible values are `30`, `60`, `90`, `120`, `180`, `270`, `365`, `550` or `730`. Defaults to `90`.
  final pulumi.Input<int?>? retentionInDays,

  /// Specifies the percentage of the data produced by the monitored application that is sampled for Application Insights telemetry. Defaults to `100`.
  final pulumi.Input<double?>? samplingPercentage,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the id of a log analytics workspace resource.
  ///
  /// &gt; **Note:** `workspaceId` cannot be removed after set. More details can be found at [Migrate to workspace-based Application Insights resources](https://docs.microsoft.com/azure/azure-monitor/app/convert-classic-resource#migration-process). If `workspaceId` is not specified but you encounter a diff, this might indicate a Microsoft initiated automatic migration from classic resources to workspace-based resources. If this is the case, please update `workspaceId` in the config file to the new value.
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': ?appId,
      'applicationType': ?applicationType,
      'connectionString': ?connectionString,
      'dailyDataCapInGb': ?dailyDataCapInGb,
      'dailyDataCapNotificationsDisabled': ?dailyDataCapNotificationsDisabled,
      'dailyDataCapNotificationsEnabled': ?dailyDataCapNotificationsEnabled,
      'disableIpMasking': ?disableIpMasking,
      'forceCustomerStorageForProfiler': ?forceCustomerStorageForProfiler,
      'instrumentationKey': ?instrumentationKey,
      'internetIngestionEnabled': ?internetIngestionEnabled,
      'internetQueryEnabled': ?internetQueryEnabled,
      'ipMaskingEnabled': ?ipMaskingEnabled,
      'localAuthenticationDisabled': ?localAuthenticationDisabled,
      'localAuthenticationEnabled': ?localAuthenticationEnabled,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'retentionInDays': ?retentionInDays,
      'samplingPercentage': ?samplingPercentage,
      'tags': ?tags,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      applicationType: pulumi.decodeOptionalInput(
        map['applicationType'],
        pulumi.decodeString,
      ),
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      dailyDataCapInGb: pulumi.decodeOptionalInput(
        map['dailyDataCapInGb'],
        pulumi.decodeNumber,
      ),
      dailyDataCapNotificationsDisabled: pulumi.decodeOptionalInput(
        map['dailyDataCapNotificationsDisabled'],
        pulumi.decodeBool,
      ),
      dailyDataCapNotificationsEnabled: pulumi.decodeOptionalInput(
        map['dailyDataCapNotificationsEnabled'],
        pulumi.decodeBool,
      ),
      disableIpMasking: pulumi.decodeOptionalInput(
        map['disableIpMasking'],
        pulumi.decodeBool,
      ),
      forceCustomerStorageForProfiler: pulumi.decodeOptionalInput(
        map['forceCustomerStorageForProfiler'],
        pulumi.decodeBool,
      ),
      instrumentationKey: pulumi.decodeOptionalInput(
        map['instrumentationKey'],
        pulumi.decodeString,
      ),
      internetIngestionEnabled: pulumi.decodeOptionalInput(
        map['internetIngestionEnabled'],
        pulumi.decodeBool,
      ),
      internetQueryEnabled: pulumi.decodeOptionalInput(
        map['internetQueryEnabled'],
        pulumi.decodeBool,
      ),
      ipMaskingEnabled: pulumi.decodeOptionalInput(
        map['ipMaskingEnabled'],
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
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retentionInDays: pulumi.decodeOptionalInput(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
      samplingPercentage: pulumi.decodeOptionalInput(
        map['samplingPercentage'],
        pulumi.decodeNumber,
      ),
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
