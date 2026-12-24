import 'package:pulumi/pulumi.dart' as pulumi;

import 'dynamic_delivery_attribute_mapping.dart';
import 'static_delivery_attribute_mapping.dart';

/// Information about the webhook destination for an event subscription.
class WebHookEventSubscriptionDestination {
  /// The Azure Active Directory Application ID or URI to get the access token that will be included as the bearer token in delivery requests.
  final pulumi.Input<String?>? azureActiveDirectoryApplicationIdOrUri;

  /// The Azure Active Directory Tenant ID to get the access token that will be included as the bearer token in delivery requests.
  final pulumi.Input<String?>? azureActiveDirectoryTenantId;

  /// Delivery attribute details.
  final pulumi.Input<List<dynamic>?>? deliveryAttributeMappings;

  /// Type of the endpoint for the event subscription destination.
  /// Expected value is 'WebHook'.
  final pulumi.Input<String> endpointType;

  /// The URL that represents the endpoint of the destination of an event subscription.
  final pulumi.Input<String?>? endpointUrl;

  /// Maximum number of events per batch.
  final pulumi.Input<int?>? maxEventsPerBatch;

  /// Minimum TLS version that should be supported by webhook endpoint
  final pulumi.Input<dynamic>? minimumTlsVersionAllowed;

  /// Preferred batch size in Kilobytes.
  final pulumi.Input<int?>? preferredBatchSizeInKilobytes;

  /// Creates a new [WebHookEventSubscriptionDestination].
  /// [azureActiveDirectoryApplicationIdOrUri] The Azure Active Directory Application ID or URI to get the access token that will be included as the bearer token in delivery requests.
  /// [azureActiveDirectoryTenantId] The Azure Active Directory Tenant ID to get the access token that will be included as the bearer token in delivery requests.
  /// [deliveryAttributeMappings] Delivery attribute details.
  /// [endpointType] Type of the endpoint for the event subscription destination.
  /// [endpointUrl] The URL that represents the endpoint of the destination of an event subscription.
  /// [maxEventsPerBatch] Maximum number of events per batch.
  /// [minimumTlsVersionAllowed] Minimum TLS version that should be supported by webhook endpoint
  /// [preferredBatchSizeInKilobytes] Preferred batch size in Kilobytes.
  new({
    this.azureActiveDirectoryApplicationIdOrUri,
    this.azureActiveDirectoryTenantId,
    this.deliveryAttributeMappings,
    required this.endpointType,
    this.endpointUrl,
    pulumi.Input<int?>? maxEventsPerBatch,
    this.minimumTlsVersionAllowed,
    pulumi.Input<int?>? preferredBatchSizeInKilobytes,
  }) : maxEventsPerBatch = maxEventsPerBatch ?? pulumi.Input.fromValue(1),
       preferredBatchSizeInKilobytes =
           preferredBatchSizeInKilobytes ?? pulumi.Input.fromValue(64);

  /// Typed view of [deliveryAttributeMappings].
  pulumi.Output<
    List<WebHookEventSubscriptionDestinationDeliveryAttributeMappingsUnion>?
  >?
  get deliveryAttributeMappingsValue =>
      deliveryAttributeMappings?.toOutput().apply<
        List<WebHookEventSubscriptionDestinationDeliveryAttributeMappingsUnion>?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<
                WebHookEventSubscriptionDestinationDeliveryAttributeMappingsUnion
              >
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    WebHookEventSubscriptionDestinationDeliveryAttributeMappingsUnion
                  >(
                    items,
                    WebHookEventSubscriptionDestinationDeliveryAttributeMappingsUnion
                        .fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureActiveDirectoryApplicationIdOrUri':
          ?azureActiveDirectoryApplicationIdOrUri,
      'azureActiveDirectoryTenantId': ?azureActiveDirectoryTenantId,
      'deliveryAttributeMappings': ?deliveryAttributeMappings,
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
        (value) => value,
      ),
      preferredBatchSizeInKilobytes: pulumi.decodeOptionalInput(
        map['preferredBatchSizeInKilobytes'],
        pulumi.decodeInt,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class WebHookEventSubscriptionDestinationDeliveryAttributeMappingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    WebHookEventSubscriptionDestinationDeliveryAttributeMappingsUnion item =>
      item,
    DynamicDeliveryAttributeMapping item =>
      WebHookEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMapping(
        item,
      ),
    StaticDeliveryAttributeMapping item =>
      WebHookEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMapping(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      WebHookEventSubscriptionDestinationDeliveryAttributeMappingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid WebHookEventSubscriptionDestinationDeliveryAttributeMappingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Dynamic' =>
      WebHookEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMapping(
        DynamicDeliveryAttributeMapping.fromMap(map),
      ),
    'Static' =>
      WebHookEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMapping(
        StaticDeliveryAttributeMapping.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown WebHookEventSubscriptionDestinationDeliveryAttributeMappingsUnion discriminator',
    ),
  };
}

final class const WebHookEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsDynamicDeliveryAttributeMapping(
  final DynamicDeliveryAttributeMapping value,
) extends WebHookEventSubscriptionDestinationDeliveryAttributeMappingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Dynamic', ...value.toMap()};
}

final class const WebHookEventSubscriptionDestinationDeliveryAttributeMappingsUnionAsStaticDeliveryAttributeMapping(
  final StaticDeliveryAttributeMapping value,
) extends WebHookEventSubscriptionDestinationDeliveryAttributeMappingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Static', ...value.toMap()};
}
