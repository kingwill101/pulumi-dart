// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_dog_configuration_response.dart';
import 'otlp_configuration_response.dart';

/// Configuration of Open Telemetry destinations
class const DestinationsConfigurationResponse({
  /// Open telemetry datadog destination configuration
  final pulumi.Input<DataDogConfigurationResponse?>? dataDogConfiguration,

  /// Open telemetry otlp configurations
  final pulumi.Input<List<OtlpConfigurationResponse>?>? otlpConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataDogConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DataDogConfigurationResponse,
            Map<String, dynamic>
          >(dataDogConfiguration, (value) => value.toMap()),
      'otlpConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<OtlpConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            otlpConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  OtlpConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataDogConfiguration: pulumi.decodeOptionalObjectInput(
        map['dataDogConfiguration'],
        DataDogConfigurationResponse.fromMap,
      ),
      otlpConfigurations: pulumi.decodeOptionalInput(
        map['otlpConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, OtlpConfigurationResponse.fromMap),
      ),
    );
  }
}
