// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_applicationinsights_component_args_doc}
/// The set of arguments for Component.
/// {@endtemplate}
/// {@macro pulumi_applicationinsights_component_args_doc}
class ComponentArgs {
  /// Type of application being monitored.
  final pulumi.Input<dynamic> applicationType;

  /// Disable IP masking.
  final pulumi.Input<bool?>? disableIpMasking;

  /// Disable Non-AAD based Auth.
  final pulumi.Input<bool?>? disableLocalAuth;

  /// Used by the Application Insights system to determine what kind of flow this component was created by. This is to be set to 'Bluefield' when creating/updating a component via the REST API.
  final pulumi.Input<dynamic>? flowType;

  /// Force users to create their own storage account for profiler and debugger.
  final pulumi.Input<bool?>? forceCustomerStorageForProfiler;

  /// The unique application ID created when a new application is added to HockeyApp, used for communications with HockeyApp.
  final pulumi.Input<String?>? hockeyAppId;

  /// Purge data immediately after 30 days.
  final pulumi.Input<bool?>? immediatePurgeDataOn30Days;

  /// Indicates the flow of the ingestion.
  final pulumi.Input<dynamic>? ingestionMode;

  /// The kind of application that this component refers to, used to customize UI. This value is a freeform string, values should typically be one of the following: web, ios, other, store, java, phone.
  final pulumi.Input<String> kind;

  /// Resource location
  final pulumi.Input<String?>? location;

  /// The network access type for accessing Application Insights ingestion.
  final pulumi.Input<dynamic>? publicNetworkAccessForIngestion;

  /// The network access type for accessing Application Insights query.
  final pulumi.Input<dynamic>? publicNetworkAccessForQuery;

  /// Describes what tool created this Application Insights component. Customers using this API should set this to the default 'rest'.
  final pulumi.Input<dynamic>? requestSource;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// The name of the Application Insights component resource.
  final pulumi.Input<String?>? resourceName;

  /// Retention period in days.
  final pulumi.Input<int?>? retentionInDays;

  /// Percentage of the data produced by the application being monitored that is being sampled for Application Insights telemetry.
  final pulumi.Input<double?>? samplingPercentage;

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags;

  /// Resource Id of the log analytics workspace which the data will be ingested to. This property is required to create an application with this API version. Applications from older versions will not have this property.
  final pulumi.Input<String?>? workspaceResourceId;

  /// Creates a new [ComponentArgs].
  /// [applicationType] Type of application being monitored.
  /// [disableIpMasking] Disable IP masking.
  /// [disableLocalAuth] Disable Non-AAD based Auth.
  /// [flowType] Used by the Application Insights system to determine what kind of flow this component was created by. This is to be set to 'Bluefield' when creating/updating a component via the REST API.
  /// [forceCustomerStorageForProfiler] Force users to create their own storage account for profiler and debugger.
  /// [hockeyAppId] The unique application ID created when a new application is added to HockeyApp, used for communications with HockeyApp.
  /// [immediatePurgeDataOn30Days] Purge data immediately after 30 days.
  /// [ingestionMode] Indicates the flow of the ingestion.
  /// [kind] The kind of application that this component refers to, used to customize UI. This value is a freeform string, values should typically be one of the following: web, ios, other, store, java, phone.
  /// [location] Resource location
  /// [publicNetworkAccessForIngestion] The network access type for accessing Application Insights ingestion.
  /// [publicNetworkAccessForQuery] The network access type for accessing Application Insights query.
  /// [requestSource] Describes what tool created this Application Insights component. Customers using this API should set this to the default 'rest'.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [resourceName] The name of the Application Insights component resource.
  /// [retentionInDays] Retention period in days.
  /// [samplingPercentage] Percentage of the data produced by the application being monitored that is being sampled for Application Insights telemetry.
  /// [tags] Resource tags
  /// [workspaceResourceId] Resource Id of the log analytics workspace which the data will be ingested to. This property is required to create an application with this API version. Applications from older versions will not have this property.
  new({
    pulumi.Input<dynamic>? applicationType,
    this.disableIpMasking,
    this.disableLocalAuth,
    pulumi.Input<dynamic>? flowType,
    this.forceCustomerStorageForProfiler,
    this.hockeyAppId,
    this.immediatePurgeDataOn30Days,
    pulumi.Input<dynamic>? ingestionMode,
    required this.kind,
    this.location,
    pulumi.Input<dynamic>? publicNetworkAccessForIngestion,
    pulumi.Input<dynamic>? publicNetworkAccessForQuery,
    pulumi.Input<dynamic>? requestSource,
    required this.resourceGroupName,
    this.resourceName,
    this.retentionInDays,
    this.samplingPercentage,
    this.tags,
    this.workspaceResourceId,
  }) : applicationType = applicationType ?? pulumi.Input.fromValue('web'),
       flowType = flowType ?? pulumi.Input.fromValue('Bluefield'),
       ingestionMode = ingestionMode ?? pulumi.Input.fromValue('LogAnalytics'),
       publicNetworkAccessForIngestion =
           publicNetworkAccessForIngestion ?? pulumi.Input.fromValue('Enabled'),
       publicNetworkAccessForQuery =
           publicNetworkAccessForQuery ?? pulumi.Input.fromValue('Enabled'),
       requestSource = requestSource ?? pulumi.Input.fromValue('rest');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationType': applicationType,
      'disableIpMasking': ?disableIpMasking,
      'disableLocalAuth': ?disableLocalAuth,
      'flowType': ?flowType,
      'forceCustomerStorageForProfiler': ?forceCustomerStorageForProfiler,
      'hockeyAppId': ?hockeyAppId,
      'immediatePurgeDataOn30Days': ?immediatePurgeDataOn30Days,
      'ingestionMode': ?ingestionMode,
      'kind': kind,
      'location': ?location,
      'publicNetworkAccessForIngestion': ?publicNetworkAccessForIngestion,
      'publicNetworkAccessForQuery': ?publicNetworkAccessForQuery,
      'requestSource': ?requestSource,
      'resourceGroupName': resourceGroupName,
      'resourceName': ?resourceName,
      'retentionInDays': ?retentionInDays,
      'samplingPercentage': ?samplingPercentage,
      'tags': ?tags,
      'workspaceResourceId': ?workspaceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationType: pulumi.decodeInput(
        map['applicationType'],
        (value) => value,
      ),
      disableIpMasking: pulumi.decodeOptionalInput(
        map['disableIpMasking'],
        pulumi.decodeBool,
      ),
      disableLocalAuth: pulumi.decodeOptionalInput(
        map['disableLocalAuth'],
        pulumi.decodeBool,
      ),
      flowType: pulumi.decodeOptionalInput(map['flowType'], (value) => value),
      forceCustomerStorageForProfiler: pulumi.decodeOptionalInput(
        map['forceCustomerStorageForProfiler'],
        pulumi.decodeBool,
      ),
      hockeyAppId: pulumi.decodeOptionalInput(
        map['hockeyAppId'],
        pulumi.decodeString,
      ),
      immediatePurgeDataOn30Days: pulumi.decodeOptionalInput(
        map['immediatePurgeDataOn30Days'],
        pulumi.decodeBool,
      ),
      ingestionMode: pulumi.decodeOptionalInput(
        map['ingestionMode'],
        (value) => value,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      publicNetworkAccessForIngestion: pulumi.decodeOptionalInput(
        map['publicNetworkAccessForIngestion'],
        (value) => value,
      ),
      publicNetworkAccessForQuery: pulumi.decodeOptionalInput(
        map['publicNetworkAccessForQuery'],
        (value) => value,
      ),
      requestSource: pulumi.decodeOptionalInput(
        map['requestSource'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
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
      workspaceResourceId: pulumi.decodeOptionalInput(
        map['workspaceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
