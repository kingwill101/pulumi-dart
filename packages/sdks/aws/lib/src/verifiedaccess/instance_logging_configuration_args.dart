// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_logging_configuration_access_logs.dart';

/// {@template pulumi_verifiedaccess_instance_logging_configuration_instance_logging_configuration_args_doc}
/// The set of arguments for InstanceLoggingConfiguration.
/// {@endtemplate}
/// {@macro pulumi_verifiedaccess_instance_logging_configuration_instance_logging_configuration_args_doc}
class const InstanceLoggingConfigurationArgs({
  /// Block that specifies the configuration options for Verified Access instances. Detailed below.
  required final pulumi.Input<InstanceLoggingConfigurationAccessLogs>
  accessLogs,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the Verified Access instance.
  required final pulumi.Input<String> verifiedaccessInstanceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLogs':
          pulumi.Input.mapInputValue<
            InstanceLoggingConfigurationAccessLogs,
            Map<String, dynamic>
          >(accessLogs, (value) => value.toMap()),
      'region': ?region,
      'verifiedaccessInstanceId': verifiedaccessInstanceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLogs: pulumi.decodeObjectInput(
        map['accessLogs'],
        InstanceLoggingConfigurationAccessLogs.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      verifiedaccessInstanceId: pulumi.decodeInput(
        map['verifiedaccessInstanceId'],
        pulumi.decodeString,
      ),
    );
  }
}
