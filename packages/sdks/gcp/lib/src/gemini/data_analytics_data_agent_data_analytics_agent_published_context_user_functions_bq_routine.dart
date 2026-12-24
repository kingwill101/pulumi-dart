// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_analytics_data_agent_data_analytics_agent_published_context_user_functions_bq_routine_routine_reference.dart';

class const DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextUserFunctionsBqRoutine({
  /// Optional. User override or addition to description, to tell the agent when to use the UDF.
  final pulumi.Input<String?>? description,

  /// Optional. The reference to the BigQuery routine.
  /// Structure is documented below.
  final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextUserFunctionsBqRoutineRoutineReference?
  >?
  routineReference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'routineReference':
          ?pulumi.Input.mapOptionalInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextUserFunctionsBqRoutineRoutineReference,
            Map<String, dynamic>
          >(routineReference, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      routineReference: pulumi.decodeOptionalObjectInput(
        map['routineReference'],
        DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextUserFunctionsBqRoutineRoutineReference
            .fromMap,
      ),
    );
  }
}
