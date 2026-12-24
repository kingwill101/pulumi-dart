// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_dog_configuration.dart';
import 'otlp_configuration.dart';

/// Configuration of Open Telemetry destinations
class const DestinationsConfiguration({
  /// Open telemetry datadog destination configuration
  final pulumi.Input<DataDogConfiguration?>? dataDogConfiguration,

  /// Open telemetry otlp configurations
  final pulumi.Input<List<OtlpConfiguration>?>? otlpConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDogConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DataDogConfiguration,
            Map<String, dynamic>
          >(dataDogConfiguration, (value) => value.toMap()),
      'otlpConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<OtlpConfiguration>,
            List<Map<String, dynamic>>
          >(
            otlpConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  OtlpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataDogConfiguration: pulumi.decodeOptionalObjectInput(
        map['dataDogConfiguration'],
        DataDogConfiguration.fromMap,
      ),
      otlpConfigurations: pulumi.decodeOptionalInput(
        map['otlpConfigurations'],
        (value) => pulumi.decodeObjectList(value, OtlpConfiguration.fromMap),
      ),
    );
  }
}
