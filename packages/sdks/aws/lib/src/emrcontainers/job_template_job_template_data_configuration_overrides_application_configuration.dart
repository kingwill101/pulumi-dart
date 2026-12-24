// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_job_template_data_configuration_overrides_application_configuration_configuration.dart';

class const JobTemplateJobTemplateDataConfigurationOverridesApplicationConfiguration({
  /// The classification within a configuration.
  required final pulumi.Input<String> classification,

  /// A list of additional configurations to apply within a configuration object.
  final pulumi.Input<
    List<
      JobTemplateJobTemplateDataConfigurationOverridesApplicationConfigurationConfiguration
    >?
  >?
  configurations,

  /// A set of properties specified within a configuration classification.
  final pulumi.Input<Map<String, String>?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classification': classification,
      'configurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              JobTemplateJobTemplateDataConfigurationOverridesApplicationConfigurationConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            configurations,
            (value) =>
                pulumi.Input.encodeList<
                  JobTemplateJobTemplateDataConfigurationOverridesApplicationConfigurationConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'properties': ?properties,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classification: pulumi.decodeInput(
        map['classification'],
        pulumi.decodeString,
      ),
      configurations: pulumi.decodeOptionalInput(
        map['configurations'],
        (value) => pulumi.decodeObjectList(
          value,
          JobTemplateJobTemplateDataConfigurationOverridesApplicationConfigurationConfiguration
              .fromMap,
        ),
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
