// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_application_configuration_sql_application_configuration_input.dart';
import 'application_application_configuration_sql_application_configuration_output.dart';
import 'application_application_configuration_sql_application_configuration_reference_data_source.dart';

class const ApplicationApplicationConfigurationSqlApplicationConfiguration({
  /// Input stream used by the application. See `input` Block below.
  final pulumi.Input<
    ApplicationApplicationConfigurationSqlApplicationConfigurationInput?
  >?
  input,

  /// Destination streams used by the application. See `output` Block below.
  final pulumi.Input<
    List<ApplicationApplicationConfigurationSqlApplicationConfigurationOutput>?
  >?
  outputs,

  /// Reference data source used by the application. See `referenceDataSource` Block below.
  final pulumi.Input<
    ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSource?
  >?
  referenceDataSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfigurationSqlApplicationConfigurationInput,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'outputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ApplicationApplicationConfigurationSqlApplicationConfigurationOutput
            >,
            List<Map<String, dynamic>>
          >(
            outputs,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationApplicationConfigurationSqlApplicationConfigurationOutput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'referenceDataSource':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSource,
            Map<String, dynamic>
          >(referenceDataSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        ApplicationApplicationConfigurationSqlApplicationConfigurationInput
            .fromMap,
      ),
      outputs: pulumi.decodeOptionalInput(
        map['outputs'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationApplicationConfigurationSqlApplicationConfigurationOutput
              .fromMap,
        ),
      ),
      referenceDataSource: pulumi.decodeOptionalObjectInput(
        map['referenceDataSource'],
        ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSource
            .fromMap,
      ),
    );
  }
}
