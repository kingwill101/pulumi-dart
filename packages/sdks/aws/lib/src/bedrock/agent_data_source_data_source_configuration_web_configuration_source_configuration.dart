// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_data_source_data_source_configuration_web_configuration_source_configuration_url_configuration.dart';

class const AgentDataSourceDataSourceConfigurationWebConfigurationSourceConfiguration({
  /// URL configuration of your web data source. See `urlConfiguration` Block for details.
  required final pulumi.Input<
    AgentDataSourceDataSourceConfigurationWebConfigurationSourceConfigurationUrlConfiguration
  >
  urlConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'urlConfiguration':
          pulumi.Input.mapInputValue<
            AgentDataSourceDataSourceConfigurationWebConfigurationSourceConfigurationUrlConfiguration,
            Map<String, dynamic>
          >(urlConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      urlConfiguration: pulumi.decodeObjectInput(
        map['urlConfiguration'],
        AgentDataSourceDataSourceConfigurationWebConfigurationSourceConfigurationUrlConfiguration
            .fromMap,
      ),
    );
  }
}
