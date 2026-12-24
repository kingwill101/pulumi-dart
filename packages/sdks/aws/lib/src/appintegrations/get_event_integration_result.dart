// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_event_integration_event_filter.dart';

/// Result data returned by getEventIntegration.
class const GetEventIntegrationResult({
  /// ARN of the AppIntegrations Event Integration.
  final String? arn,

  /// Description of the Event Integration.
  final String? description,

  /// Block that defines the configuration information for the event filter. The Event Filter block is documented below.
  final List<GetEventIntegrationEventFilter>? eventFilters,

  /// EventBridge bus.
  final String? eventbridgeBus,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? region,

  /// Metadata that you can assign to help organize the report plans you create.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'eventFilters': ?switch (eventFilters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEventIntegrationEventFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'eventbridgeBus': ?eventbridgeBus,
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      eventFilters: pulumi.decodeOptional(
        map['eventFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEventIntegrationEventFilter.fromMap,
        ),
      ),
      eventbridgeBus: pulumi.decodeOptional(
        map['eventbridgeBus'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
