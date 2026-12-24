// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_set_event_destination_event_destination_cloud_watch_destination_dimension_configuration.dart';

class const ConfigurationSetEventDestinationEventDestinationCloudWatchDestination({
  /// Array of objects that define the dimensions to use when you send email events to Amazon CloudWatch. See `dimensionConfiguration` Block for details.
  required final pulumi.Input<
    List<
      ConfigurationSetEventDestinationEventDestinationCloudWatchDestinationDimensionConfiguration
    >
  >
  dimensionConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensionConfigurations':
          pulumi.Input.mapInputValue<
            List<
              ConfigurationSetEventDestinationEventDestinationCloudWatchDestinationDimensionConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            dimensionConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ConfigurationSetEventDestinationEventDestinationCloudWatchDestinationDimensionConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensionConfigurations: pulumi.decodeInput(
        map['dimensionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ConfigurationSetEventDestinationEventDestinationCloudWatchDestinationDimensionConfiguration
              .fromMap,
        ),
      ),
    );
  }
}
