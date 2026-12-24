// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_set_event_destination_event_destination.dart';

/// Input properties used for looking up and filtering ConfigurationSetEventDestination resources.
class const ConfigurationSetEventDestinationState({
  /// Name of the configuration set.
  final pulumi.Input<String?>? configurationSetName,

  /// Object that defines the event destination. See `eventDestination` Block for details.
  final pulumi.Input<ConfigurationSetEventDestinationEventDestination?>?
  eventDestination,

  /// Name that identifies the event destination within the configuration set.
  final pulumi.Input<String?>? eventDestinationName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationSetName': ?configurationSetName,
      'eventDestination':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationSetEventDestinationEventDestination,
            Map<String, dynamic>
          >(eventDestination, (value) => value.toMap()),
      'eventDestinationName': ?eventDestinationName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationSetName: pulumi.decodeOptionalInput(
        map['configurationSetName'],
        pulumi.decodeString,
      ),
      eventDestination: pulumi.decodeOptionalObjectInput(
        map['eventDestination'],
        ConfigurationSetEventDestinationEventDestination.fromMap,
      ),
      eventDestinationName: pulumi.decodeOptionalInput(
        map['eventDestinationName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
