// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getExportConfiguration.
class const GetExportConfigurationResult({
  /// The name of the Application Insights component.
  final String? applicationName,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The name of the destination storage container.
  final String? containerName,

  /// The name of destination account.
  final String? destinationAccountId,

  /// The destination account location ID.
  final String? destinationStorageLocationId,

  /// The destination storage account subscription ID.
  final String? destinationStorageSubscriptionId,

  /// The destination type.
  final String? destinationType,

  /// The unique ID of the export configuration inside an Application Insights component. It is auto generated when the Continuous Export configuration is created.
  final String? exportId,

  /// This indicates current Continuous Export configuration status. The possible values are 'Preparing', 'Success', 'Failure'.
  final String? exportStatus,

  /// The instrumentation key of the Application Insights component.
  final String? instrumentationKey,

  /// This will be 'true' if the Continuous Export configuration is enabled, otherwise it will be 'false'.
  final String? isUserEnabled,

  /// The last time the Continuous Export configuration started failing.
  final String? lastGapTime,

  /// The last time data was successfully delivered to the destination storage container for this Continuous Export configuration.
  final String? lastSuccessTime,

  /// Last time the Continuous Export configuration was updated.
  final String? lastUserUpdate,

  /// Deprecated
  final String? notificationQueueEnabled,

  /// This is the reason the Continuous Export configuration started failing. It can be 'AzureStorageNotFound' or 'AzureStorageAccessDenied'.
  final String? permanentErrorReason,

  /// This comma separated list of document types that will be exported. The possible values include 'Requests', 'Event', 'Exceptions', 'Metrics', 'PageViews', 'PageViewPerformance', 'Rdd', 'PerformanceCounters', 'Availability', 'Messages'.
  final String? recordTypes,

  /// The resource group of the Application Insights component.
  final String? resourceGroup,

  /// The name of the destination storage account.
  final String? storageName,

  /// The subscription of the Application Insights component.
  final String? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': ?applicationName,
      'azureApiVersion': ?azureApiVersion,
      'containerName': ?containerName,
      'destinationAccountId': ?destinationAccountId,
      'destinationStorageLocationId': ?destinationStorageLocationId,
      'destinationStorageSubscriptionId': ?destinationStorageSubscriptionId,
      'destinationType': ?destinationType,
      'exportId': ?exportId,
      'exportStatus': ?exportStatus,
      'instrumentationKey': ?instrumentationKey,
      'isUserEnabled': ?isUserEnabled,
      'lastGapTime': ?lastGapTime,
      'lastSuccessTime': ?lastSuccessTime,
      'lastUserUpdate': ?lastUserUpdate,
      'notificationQueueEnabled': ?notificationQueueEnabled,
      'permanentErrorReason': ?permanentErrorReason,
      'recordTypes': ?recordTypes,
      'resourceGroup': ?resourceGroup,
      'storageName': ?storageName,
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationName: pulumi.decodeOptional(
        map['applicationName'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      containerName: pulumi.decodeOptional(
        map['containerName'],
        pulumi.decodeString,
      ),
      destinationAccountId: pulumi.decodeOptional(
        map['destinationAccountId'],
        pulumi.decodeString,
      ),
      destinationStorageLocationId: pulumi.decodeOptional(
        map['destinationStorageLocationId'],
        pulumi.decodeString,
      ),
      destinationStorageSubscriptionId: pulumi.decodeOptional(
        map['destinationStorageSubscriptionId'],
        pulumi.decodeString,
      ),
      destinationType: pulumi.decodeOptional(
        map['destinationType'],
        pulumi.decodeString,
      ),
      exportId: pulumi.decodeOptional(map['exportId'], pulumi.decodeString),
      exportStatus: pulumi.decodeOptional(
        map['exportStatus'],
        pulumi.decodeString,
      ),
      instrumentationKey: pulumi.decodeOptional(
        map['instrumentationKey'],
        pulumi.decodeString,
      ),
      isUserEnabled: pulumi.decodeOptional(
        map['isUserEnabled'],
        pulumi.decodeString,
      ),
      lastGapTime: pulumi.decodeOptional(
        map['lastGapTime'],
        pulumi.decodeString,
      ),
      lastSuccessTime: pulumi.decodeOptional(
        map['lastSuccessTime'],
        pulumi.decodeString,
      ),
      lastUserUpdate: pulumi.decodeOptional(
        map['lastUserUpdate'],
        pulumi.decodeString,
      ),
      notificationQueueEnabled: pulumi.decodeOptional(
        map['notificationQueueEnabled'],
        pulumi.decodeString,
      ),
      permanentErrorReason: pulumi.decodeOptional(
        map['permanentErrorReason'],
        pulumi.decodeString,
      ),
      recordTypes: pulumi.decodeOptional(
        map['recordTypes'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeOptional(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      storageName: pulumi.decodeOptional(
        map['storageName'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptional(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
