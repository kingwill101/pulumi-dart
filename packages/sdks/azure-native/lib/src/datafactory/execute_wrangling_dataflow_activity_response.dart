// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency_response.dart';
import 'activity_policy_response.dart';
import 'continuation_settings_reference_response.dart';
import 'data_flow_reference_response.dart';
import 'data_flow_staging_info_response.dart';
import 'execute_data_flow_activity_type_properties_compute_response.dart';
import 'integration_runtime_reference_response.dart';
import 'power_query_sink_mapping_response.dart';
import 'power_query_sink_response.dart';
import 'user_property_response.dart';

/// Execute power query activity.
class const ExecuteWranglingDataflowActivityResponse({
  /// Compute properties for data flow activity.
  final pulumi.Input<ExecuteDataFlowActivityTypePropertiesComputeResponse?>?
  compute,

  /// Continuation settings for execute data flow activity.
  final pulumi.Input<ContinuationSettingsReferenceResponse?>?
  continuationSettings,

  /// Continue on error setting used for data flow execution. Enables processing to continue if a sink fails. Type: boolean (or Expression with resultType boolean)
  final pulumi.Input<dynamic>? continueOnError,

  /// Data flow reference.
  required final pulumi.Input<DataFlowReferenceResponse> dataFlow,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependencyResponse>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReferenceResponse?>? integrationRuntime,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<String?>? onInactiveMarkAs,

  /// Activity policy.
  final pulumi.Input<ActivityPolicyResponse?>? policy,

  /// List of mapping for Power Query mashup query to sink dataset(s).
  final pulumi.Input<List<PowerQuerySinkMappingResponse>?>? queries,

  /// Concurrent run setting used for data flow execution. Allows sinks with the same save order to be processed concurrently. Type: boolean (or Expression with resultType boolean)
  final pulumi.Input<dynamic>? runConcurrently,

  /// (Deprecated. Please use Queries). List of Power Query activity sinks mapped to a queryName.
  final pulumi.Input<Map<String, PowerQuerySinkResponse>?>? sinks,

  /// Specify number of parallel staging for sources applicable to the sink. Type: integer (or Expression with resultType integer)
  final pulumi.Input<dynamic>? sourceStagingConcurrency,

  /// Staging info for execute data flow activity.
  final pulumi.Input<DataFlowStagingInfoResponse?>? staging,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<String?>? state,

  /// Trace level setting used for data flow monitoring output. Supported values are: 'coarse', 'fine', and 'none'. Type: string (or Expression with resultType string)
  final pulumi.Input<dynamic>? traceLevel,

  /// Type of activity.
  /// Expected value is 'ExecuteWranglingDataflow'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserPropertyResponse>?>? userProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compute':
          ?pulumi.Input.mapOptionalInputValue<
            ExecuteDataFlowActivityTypePropertiesComputeResponse,
            Map<String, dynamic>
          >(compute, (value) => value.toMap()),
      'continuationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ContinuationSettingsReferenceResponse,
            Map<String, dynamic>
          >(continuationSettings, (value) => value.toMap()),
      'continueOnError': ?continueOnError,
      'dataFlow':
          pulumi.Input.mapInputValue<
            DataFlowReferenceResponse,
            Map<String, dynamic>
          >(dataFlow, (value) => value.toMap()),
      'dependsOn':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActivityDependencyResponse>,
            List<Map<String, dynamic>>
          >(
            dependsOn,
            (value) =>
                pulumi.Input.encodeList<
                  ActivityDependencyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'integrationRuntime':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReferenceResponse,
            Map<String, dynamic>
          >(integrationRuntime, (value) => value.toMap()),
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicyResponse,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'queries':
          ?pulumi.Input.mapOptionalInputValue<
            List<PowerQuerySinkMappingResponse>,
            List<Map<String, dynamic>>
          >(
            queries,
            (value) =>
                pulumi.Input.encodeList<
                  PowerQuerySinkMappingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'runConcurrently': ?runConcurrently,
      'sinks':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PowerQuerySinkResponse>,
            Map<String, Map<String, dynamic>>
          >(
            sinks,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PowerQuerySinkResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceStagingConcurrency': ?sourceStagingConcurrency,
      'staging':
          ?pulumi.Input.mapOptionalInputValue<
            DataFlowStagingInfoResponse,
            Map<String, dynamic>
          >(staging, (value) => value.toMap()),
      'state': ?state,
      'traceLevel': ?traceLevel,
      'type': type,
      'userProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserPropertyResponse>,
            List<Map<String, dynamic>>
          >(
            userProperties,
            (value) =>
                pulumi.Input.encodeList<
                  UserPropertyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compute: pulumi.decodeOptionalObjectInput(
        map['compute'],
        ExecuteDataFlowActivityTypePropertiesComputeResponse.fromMap,
      ),
      continuationSettings: pulumi.decodeOptionalObjectInput(
        map['continuationSettings'],
        ContinuationSettingsReferenceResponse.fromMap,
      ),
      continueOnError: pulumi.decodeOptionalInput(
        map['continueOnError'],
        (value) => value,
      ),
      dataFlow: pulumi.decodeObjectInput(
        map['dataFlow'],
        DataFlowReferenceResponse.fromMap,
      ),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) =>
            pulumi.decodeObjectList(value, ActivityDependencyResponse.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      integrationRuntime: pulumi.decodeOptionalObjectInput(
        map['integrationRuntime'],
        IntegrationRuntimeReferenceResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicyResponse.fromMap,
      ),
      queries: pulumi.decodeOptionalInput(
        map['queries'],
        (value) => pulumi.decodeObjectList(
          value,
          PowerQuerySinkMappingResponse.fromMap,
        ),
      ),
      runConcurrently: pulumi.decodeOptionalInput(
        map['runConcurrently'],
        (value) => value,
      ),
      sinks: pulumi.decodeOptionalInput(
        map['sinks'],
        (value) =>
            pulumi.decodeObjectMap(value, PowerQuerySinkResponse.fromMap),
      ),
      sourceStagingConcurrency: pulumi.decodeOptionalInput(
        map['sourceStagingConcurrency'],
        (value) => value,
      ),
      staging: pulumi.decodeOptionalObjectInput(
        map['staging'],
        DataFlowStagingInfoResponse.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      traceLevel: pulumi.decodeOptionalInput(
        map['traceLevel'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserPropertyResponse.fromMap),
      ),
    );
  }
}
