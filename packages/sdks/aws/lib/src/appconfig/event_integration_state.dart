// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_integration_event_filter.dart';

/// Input properties used for looking up and filtering EventIntegration resources.
class const EventIntegrationState({
  /// ARN of the Event Integration.
  final pulumi.Input<String?>? arn,

  /// Description of the Event Integration.
  final pulumi.Input<String?>? description,

  /// Block that defines the configuration information for the event filter. The Event Filter block is documented below.
  final pulumi.Input<EventIntegrationEventFilter?>? eventFilter,

  /// EventBridge bus.
  final pulumi.Input<String?>? eventbridgeBus,

  /// Name of the Event Integration.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Tags to apply to the Event Integration. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'eventFilter':
          ?pulumi.Input.mapOptionalInputValue<
            EventIntegrationEventFilter,
            Map<String, dynamic>
          >(eventFilter, (value) => value.toMap()),
      'eventbridgeBus': ?eventbridgeBus,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      eventFilter: pulumi.decodeOptionalObjectInput(
        map['eventFilter'],
        EventIntegrationEventFilter.fromMap,
      ),
      eventbridgeBus: pulumi.decodeOptionalInput(
        map['eventbridgeBus'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
