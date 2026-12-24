// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_log_source_configuration.dart';

/// {@template pulumi_securitylake_custom_log_source_custom_log_source_args_doc}
/// The set of arguments for CustomLogSource.
/// {@endtemplate}
/// {@macro pulumi_securitylake_custom_log_source_custom_log_source_args_doc}
class const CustomLogSourceArgs({
  /// The configuration for the third-party custom source.
  required final pulumi.Input<CustomLogSourceConfiguration> configuration,

  /// The Open Cybersecurity Schema Framework (OCSF) event classes which describes the type of data that the custom source will send to Security Lake.
  final pulumi.Input<List<String>?>? eventClasses,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Specify the name for a third-party custom source.
  /// This must be a Regionally unique value.
  /// Has a maximum length of 20.
  required final pulumi.Input<String> sourceName,

  /// Specify the source version for the third-party custom source, to limit log collection to a specific version of custom data source.
  final pulumi.Input<String?>? sourceVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          pulumi.Input.mapInputValue<
            CustomLogSourceConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'eventClasses': ?eventClasses,
      'region': ?region,
      'sourceName': sourceName,
      'sourceVersion': ?sourceVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeObjectInput(
        map['configuration'],
        CustomLogSourceConfiguration.fromMap,
      ),
      eventClasses: pulumi.decodeOptionalInput(
        map['eventClasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sourceName: pulumi.decodeInput(map['sourceName'], pulumi.decodeString),
      sourceVersion: pulumi.decodeOptionalInput(
        map['sourceVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
