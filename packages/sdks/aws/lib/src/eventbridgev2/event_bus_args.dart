// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_bus_encryption_configuration.dart';
import 'event_bus_storage_configuration.dart';
import 'event_bus_timeouts.dart';

/// {@template pulumi_eventbridgev2_event_bus_event_bus_args_doc}
/// The set of arguments for EventBus.
/// {@endtemplate}
/// {@macro pulumi_eventbridgev2_event_bus_event_bus_args_doc}
class const EventBusArgs({
  /// Description of the event bus.
  final pulumi.Input<String?>? description,

  /// Encryption configuration for the event bus. If omitted, events are encrypted with an AWS owned key. Removing it reverts the event bus to an AWS owned key. See `encryptionConfiguration` Block below.
  final pulumi.Input<EventBusEncryptionConfiguration?>? encryptionConfiguration,

  /// Name of the event bus. Must start with an alphanumeric character and contain only alphanumeric characters, periods (`.`), hyphens (`-`), and underscores (`_`). Changing this value creates a new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Event storage configuration for the event bus. If omitted, the service default is applied. Removing it reverts the event bus to the default retention period. See `storageConfiguration` Block below.
  final pulumi.Input<EventBusStorageConfiguration?>? storageConfiguration,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<EventBusTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            EventBusEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'storageConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            EventBusStorageConfiguration,
            Map<String, dynamic>
          >(storageConfiguration, (value) => value.toMap()),
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            EventBusTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        EventBusEncryptionConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      storageConfiguration: pulumi.decodeOptionalObjectInput(
        map['storageConfiguration'],
        EventBusStorageConfiguration.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        EventBusTimeouts.fromMap,
      ),
    );
  }
}
