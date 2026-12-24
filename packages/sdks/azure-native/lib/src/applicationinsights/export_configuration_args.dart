// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_applicationinsights_export_configuration_args_doc}
/// The set of arguments for ExportConfiguration.
/// {@endtemplate}
/// {@macro pulumi_applicationinsights_export_configuration_args_doc}
class const ExportConfigurationArgs({
  /// The name of destination storage account.
  final pulumi.Input<String?>? destinationAccountId,

  /// The SAS URL for the destination storage container. It must grant write permission.
  final pulumi.Input<String?>? destinationAddress,

  /// The location ID of the destination storage container.
  final pulumi.Input<String?>? destinationStorageLocationId,

  /// The subscription ID of the destination storage container.
  final pulumi.Input<String?>? destinationStorageSubscriptionId,

  /// The Continuous Export destination type. This has to be 'Blob'.
  final pulumi.Input<String?>? destinationType,

  /// The Continuous Export configuration ID. This is unique within a Application Insights component.
  final pulumi.Input<String?>? exportId,

  /// Set to 'true' to create a Continuous Export configuration as enabled, otherwise set it to 'false'.
  final pulumi.Input<String?>? isEnabled,

  /// Deprecated
  final pulumi.Input<String?>? notificationQueueEnabled,

  /// Deprecated
  final pulumi.Input<String?>? notificationQueueUri,

  /// The document types to be exported, as comma separated values. Allowed values include 'Requests', 'Event', 'Exceptions', 'Metrics', 'PageViews', 'PageViewPerformance', 'Rdd', 'PerformanceCounters', 'Availability', 'Messages'.
  final pulumi.Input<String?>? recordTypes,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Application Insights component resource.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationAccountId': ?destinationAccountId,
      'destinationAddress': ?destinationAddress,
      'destinationStorageLocationId': ?destinationStorageLocationId,
      'destinationStorageSubscriptionId': ?destinationStorageSubscriptionId,
      'destinationType': ?destinationType,
      'exportId': ?exportId,
      'isEnabled': ?isEnabled,
      'notificationQueueEnabled': ?notificationQueueEnabled,
      'notificationQueueUri': ?notificationQueueUri,
      'recordTypes': ?recordTypes,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationAccountId: pulumi.decodeOptionalInput(
        map['destinationAccountId'],
        pulumi.decodeString,
      ),
      destinationAddress: pulumi.decodeOptionalInput(
        map['destinationAddress'],
        pulumi.decodeString,
      ),
      destinationStorageLocationId: pulumi.decodeOptionalInput(
        map['destinationStorageLocationId'],
        pulumi.decodeString,
      ),
      destinationStorageSubscriptionId: pulumi.decodeOptionalInput(
        map['destinationStorageSubscriptionId'],
        pulumi.decodeString,
      ),
      destinationType: pulumi.decodeOptionalInput(
        map['destinationType'],
        pulumi.decodeString,
      ),
      exportId: pulumi.decodeOptionalInput(
        map['exportId'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeString,
      ),
      notificationQueueEnabled: pulumi.decodeOptionalInput(
        map['notificationQueueEnabled'],
        pulumi.decodeString,
      ),
      notificationQueueUri: pulumi.decodeOptionalInput(
        map['notificationQueueUri'],
        pulumi.decodeString,
      ),
      recordTypes: pulumi.decodeOptionalInput(
        map['recordTypes'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
