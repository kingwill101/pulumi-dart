// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'query_logging_configuration_destination.dart';
import 'query_logging_configuration_timeouts.dart';

/// {@template pulumi_amp_query_logging_configuration_query_logging_configuration_args_doc}
/// The set of arguments for QueryLoggingConfiguration.
/// {@endtemplate}
/// {@macro pulumi_amp_query_logging_configuration_query_logging_configuration_args_doc}
class const QueryLoggingConfigurationArgs({
  /// Configuration block for the logging destinations. See `destination` Block.
  required final pulumi.Input<List<QueryLoggingConfigurationDestination>>
  destinations,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<QueryLoggingConfigurationTimeouts?>? timeouts,

  /// ID of the AMP workspace for which to configure query logging.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations':
          pulumi.Input.mapInputValue<
            List<QueryLoggingConfigurationDestination>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  QueryLoggingConfigurationDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            QueryLoggingConfigurationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          QueryLoggingConfigurationDestination.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        QueryLoggingConfigurationTimeouts.fromMap,
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
