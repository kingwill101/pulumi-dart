// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about the azure function destination for an event subscription.
class AzureFunctionEventSubscriptionDestinationResponse {
  /// Delivery attribute details.
  final pulumi.Input<List<dynamic>?>? deliveryAttributeMappings;

  /// Type of the endpoint for the event subscription destination.
  /// Expected value is 'AzureFunction'.
  final pulumi.Input<String> endpointType;

  /// Maximum number of events per batch.
  final pulumi.Input<int?>? maxEventsPerBatch;

  /// Preferred batch size in Kilobytes.
  final pulumi.Input<int?>? preferredBatchSizeInKilobytes;

  /// The Azure Resource Id that represents the endpoint of the Azure Function destination of an event subscription.
  final pulumi.Input<String?>? resourceId;

  /// Creates a new [AzureFunctionEventSubscriptionDestinationResponse].
  /// [deliveryAttributeMappings] Delivery attribute details.
  /// [endpointType] Type of the endpoint for the event subscription destination.
  /// [maxEventsPerBatch] Maximum number of events per batch.
  /// [preferredBatchSizeInKilobytes] Preferred batch size in Kilobytes.
  /// [resourceId] The Azure Resource Id that represents the endpoint of the Azure Function destination of an event subscription.
  new({
    this.deliveryAttributeMappings,
    required this.endpointType,
    pulumi.Input<int?>? maxEventsPerBatch,
    pulumi.Input<int?>? preferredBatchSizeInKilobytes,
    this.resourceId,
  }) : maxEventsPerBatch = maxEventsPerBatch ?? pulumi.Input.fromValue(1),
       preferredBatchSizeInKilobytes =
           preferredBatchSizeInKilobytes ?? pulumi.Input.fromValue(64);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryAttributeMappings': ?deliveryAttributeMappings,
      'endpointType': endpointType,
      'maxEventsPerBatch': ?maxEventsPerBatch,
      'preferredBatchSizeInKilobytes': ?preferredBatchSizeInKilobytes,
      'resourceId': ?resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryAttributeMappings: pulumi.decodeOptionalInput(
        map['deliveryAttributeMappings'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      endpointType: pulumi.decodeInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      maxEventsPerBatch: pulumi.decodeOptionalInput(
        map['maxEventsPerBatch'],
        pulumi.decodeInt,
      ),
      preferredBatchSizeInKilobytes: pulumi.decodeOptionalInput(
        map['preferredBatchSizeInKilobytes'],
        pulumi.decodeInt,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
