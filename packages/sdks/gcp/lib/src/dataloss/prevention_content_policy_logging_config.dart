// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_content_policy_logging_config_log_to_big_query.dart';

class const PreventionContentPolicyLoggingConfig({
  /// Log actions to BigQuery.
  /// Structure is documented below.
  final pulumi.Input<PreventionContentPolicyLoggingConfigLogToBigQuery?>?
  logToBigQuery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logToBigQuery':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionContentPolicyLoggingConfigLogToBigQuery,
            Map<String, dynamic>
          >(logToBigQuery, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logToBigQuery: pulumi.decodeOptionalObjectInput(
        map['logToBigQuery'],
        PreventionContentPolicyLoggingConfigLogToBigQuery.fromMap,
      ),
    );
  }
}
