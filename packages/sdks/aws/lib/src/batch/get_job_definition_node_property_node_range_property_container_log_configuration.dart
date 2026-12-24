// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_definition_node_property_node_range_property_container_log_configuration_secret_option.dart';

class const GetJobDefinitionNodePropertyNodeRangePropertyContainerLogConfiguration({
  /// Log driver to use for the container.
  required final pulumi.Input<String> logDriver,

  /// Configuration options to send to the log driver.
  required final pulumi.Input<Map<String, String>> options,

  /// Secrets to pass to the log configuration. See `secretOptions` below.
  required final pulumi.Input<
    List<
      GetJobDefinitionNodePropertyNodeRangePropertyContainerLogConfigurationSecretOption
    >
  >
  secretOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logDriver': logDriver,
      'options': options,
      'secretOptions':
          pulumi.Input.mapInputValue<
            List<
              GetJobDefinitionNodePropertyNodeRangePropertyContainerLogConfigurationSecretOption
            >,
            List<Map<String, dynamic>>
          >(
            secretOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionNodePropertyNodeRangePropertyContainerLogConfigurationSecretOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logDriver: pulumi.decodeInput(map['logDriver'], pulumi.decodeString),
      options: pulumi.decodeInput(
        map['options'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      secretOptions: pulumi.decodeInput(
        map['secretOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionNodePropertyNodeRangePropertyContainerLogConfigurationSecretOption
              .fromMap,
        ),
      ),
    );
  }
}
