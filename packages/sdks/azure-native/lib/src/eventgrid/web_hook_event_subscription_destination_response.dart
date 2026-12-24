// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about the webhook destination for an event subscription.
class WebHookEventSubscriptionDestinationResponse {
  /// The Azure Active Directory Application ID or URI to get the access token that will be included as the bearer token in delivery requests.
  final pulumi.Input<String?>? azureActiveDirectoryApplicationIdOrUri;

  /// The Azure Active Directory Tenant ID to get the access token that will be included as the bearer token in delivery requests.
  final pulumi.Input<String?>? azureActiveDirectoryTenantId;

  /// Delivery attribute details.
  final pulumi.Input<List<dynamic>?>? deliveryAttributeMappings;

  /// The base URL that represents the endpoint of the destination of an event subscription.
  final pulumi.Input<String> endpointBaseUrl;

  /// Type of the endpoint for the event subscription destination.
  /// Expected value is 'WebHook'.
  final pulumi.Input<String> endpointType;

  /// The URL that represents the endpoint of the destination of an event subscription.
  final pulumi.Input<String?>? endpointUrl;

  /// Maximum number of events per batch.
  final pulumi.Input<int?>? maxEventsPerBatch;

  /// Minimum TLS version that should be supported by webhook endpoint
  final pulumi.Input<String?>? minimumTlsVersionAllowed;

  /// Preferred batch size in Kilobytes.
  final pulumi.Input<int?>? preferredBatchSizeInKilobytes;

  /// Creates a new [WebHookEventSubscriptionDestinationResponse].
  /// [azureActiveDirectoryApplicationIdOrUri] The Azure Active Directory Application ID or URI to get the access token that will be included as the bearer token in delivery requests.
  /// [azureActiveDirectoryTenantId] The Azure Active Directory Tenant ID to get the access token that will be included as the bearer token in delivery requests.
  /// [deliveryAttributeMappings] Delivery attribute details.
  /// [endpointBaseUrl] The base URL that represents the endpoint of the destination of an event subscription.
  /// [endpointType] Type of the endpoint for the event subscription destination.
  /// [endpointUrl] The URL that represents the endpoint of the destination of an event subscription.
  /// [maxEventsPerBatch] Maximum number of events per batch.
  /// [minimumTlsVersionAllowed] Minimum TLS version that should be supported by webhook endpoint
  /// [preferredBatchSizeInKilobytes] Preferred batch size in Kilobytes.
  new({
    this.azureActiveDirectoryApplicationIdOrUri,
    this.azureActiveDirectoryTenantId,
    this.deliveryAttributeMappings,
    required this.endpointBaseUrl,
    required this.endpointType,
    this.endpointUrl,
    pulumi.Input<int?>? maxEventsPerBatch,
    this.minimumTlsVersionAllowed,
    pulumi.Input<int?>? preferredBatchSizeInKilobytes,
  }) : maxEventsPerBatch = maxEventsPerBatch ?? pulumi.Input.fromValue(1),
       preferredBatchSizeInKilobytes =
           preferredBatchSizeInKilobytes ?? pulumi.Input.fromValue(64);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureActiveDirectoryApplicationIdOrUri':
          ?azureActiveDirectoryApplicationIdOrUri,
      'azureActiveDirectoryTenantId': ?azureActiveDirectoryTenantId,
      'deliveryAttributeMappings': ?deliveryAttributeMappings,
      'endpointBaseUrl': endpointBaseUrl,
      'endpointType': endpointType,
      'endpointUrl': ?endpointUrl,
      'maxEventsPerBatch': ?maxEventsPerBatch,
      'minimumTlsVersionAllowed': ?minimumTlsVersionAllowed,
      'preferredBatchSizeInKilobytes': ?preferredBatchSizeInKilobytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureActiveDirectoryApplicationIdOrUri: pulumi.decodeOptionalInput(
        map['azureActiveDirectoryApplicationIdOrUri'],
        pulumi.decodeString,
      ),
      azureActiveDirectoryTenantId: pulumi.decodeOptionalInput(
        map['azureActiveDirectoryTenantId'],
        pulumi.decodeString,
      ),
      deliveryAttributeMappings: pulumi.decodeOptionalInput(
        map['deliveryAttributeMappings'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      endpointBaseUrl: pulumi.decodeInput(
        map['endpointBaseUrl'],
        pulumi.decodeString,
      ),
      endpointType: pulumi.decodeInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      endpointUrl: pulumi.decodeOptionalInput(
        map['endpointUrl'],
        pulumi.decodeString,
      ),
      maxEventsPerBatch: pulumi.decodeOptionalInput(
        map['maxEventsPerBatch'],
        pulumi.decodeInt,
      ),
      minimumTlsVersionAllowed: pulumi.decodeOptionalInput(
        map['minimumTlsVersionAllowed'],
        pulumi.decodeString,
      ),
      preferredBatchSizeInKilobytes: pulumi.decodeOptionalInput(
        map['preferredBatchSizeInKilobytes'],
        pulumi.decodeInt,
      ),
    );
  }
}
