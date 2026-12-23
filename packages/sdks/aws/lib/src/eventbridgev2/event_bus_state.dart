// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'event_bus_encryption_configuration.dart';
import 'event_bus_storage_configuration.dart';
import 'event_bus_timeouts.dart';

/// Input properties used for looking up and filtering EventBus resources.
class EventBusState {
  /// ARN of the event bus.
  final pulumi.Input<String?>? arn;
  /// Time the event bus was created, in RFC3339 format.
  final pulumi.Input<String?>? creationTime;
  /// Description of the event bus.
  final pulumi.Input<String?>? description;
  /// Encryption configuration for the event bus. If omitted, events are encrypted with an AWS owned key. Removing it reverts the event bus to an AWS owned key. See `encryptionConfiguration` Block below.
  final pulumi.Input<EventBusEncryptionConfiguration?>? encryptionConfiguration;
  /// Time the event bus was last modified, in RFC3339 format.
  final pulumi.Input<String?>? lastModifiedTime;
  /// Name of the event bus. Must start with an alphanumeric character and contain only alphanumeric characters, periods (`.`), hyphens (`-`), and underscores (`_`). Changing this value creates a new resource.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;
  /// Lifecycle state of the event bus.
  final pulumi.Input<String?>? state;
  /// Explanation of why the event bus is in its current state. Only set when the event bus is not `ACTIVE`.
  final pulumi.Input<String?>? stateReason;
  /// Event storage configuration for the event bus. If omitted, the service default is applied. Removing it reverts the event bus to the default retention period. See `storageConfiguration` Block below.
  final pulumi.Input<EventBusStorageConfiguration?>? storageConfiguration;
  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags;
  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll;
  final pulumi.Input<EventBusTimeouts?>? timeouts;

  /// Creates a new [EventBusState].
  /// [arn] ARN of the event bus.
  /// [creationTime] Time the event bus was created, in RFC3339 format.
  /// [description] Description of the event bus.
  /// [encryptionConfiguration] Encryption configuration for the event bus. If omitted, events are encrypted with an AWS owned key. Removing it reverts the event bus to an AWS owned key. See `encryptionConfiguration` Block below.
  /// [lastModifiedTime] Time the event bus was last modified, in RFC3339 format.
  /// [name] Name of the event bus. Must start with an alphanumeric character and contain only alphanumeric characters, periods (`.`), hyphens (`-`), and underscores (`_`). Changing this value creates a new resource.
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// [state] Lifecycle state of the event bus.
  /// [stateReason] Explanation of why the event bus is in its current state. Only set when the event bus is not `ACTIVE`.
  /// [storageConfiguration] Event storage configuration for the event bus. If omitted, the service default is applied. Removing it reverts the event bus to the default retention period. See `storageConfiguration` Block below.
  /// [tags] Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  /// [tagsAll] Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  /// [timeouts] Optional.
  const EventBusState({
    this.arn,
    this.creationTime,
    this.description,
    this.encryptionConfiguration,
    this.lastModifiedTime,
    this.name,
    this.region,
    this.state,
    this.stateReason,
    this.storageConfiguration,
    this.tags,
    this.tagsAll,
    this.timeouts,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'creationTime': ?creationTime,
      'description': ?description,
      'encryptionConfiguration': ?pulumi.Input.mapOptionalInputValue<EventBusEncryptionConfiguration, Map<String, dynamic>>(encryptionConfiguration, (value) => value.toMap()),
      'lastModifiedTime': ?lastModifiedTime,
      'name': ?name,
      'region': ?region,
      'state': ?state,
      'stateReason': ?stateReason,
      'storageConfiguration': ?pulumi.Input.mapOptionalInputValue<EventBusStorageConfiguration, Map<String, dynamic>>(storageConfiguration, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts': ?pulumi.Input.mapOptionalInputValue<EventBusTimeouts, Map<String, dynamic>>(timeouts, (value) => value.toMap()),
    };
  }

  factory EventBusState.fromMap(Map<String, dynamic> map) {
    return EventBusState(
      arn: (() { final guardedValue = map['arn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      creationTime: (() { final guardedValue = map['creationTime']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      description: (() { final guardedValue = map['description']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      encryptionConfiguration: (() { final guardedValue = map['encryptionConfiguration']; if (guardedValue == null) return null; return pulumi.Input.fromValue(EventBusEncryptionConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      lastModifiedTime: (() { final guardedValue = map['lastModifiedTime']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      state: (() { final guardedValue = map['state']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      stateReason: (() { final guardedValue = map['stateReason']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      storageConfiguration: (() { final guardedValue = map['storageConfiguration']; if (guardedValue == null) return null; return pulumi.Input.fromValue(EventBusStorageConfiguration.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      tags: (() { final guardedValue = map['tags']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      tagsAll: (() { final guardedValue = map['tagsAll']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      timeouts: (() { final guardedValue = map['timeouts']; if (guardedValue == null) return null; return pulumi.Input.fromValue(EventBusTimeouts.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
    );
  }
}
