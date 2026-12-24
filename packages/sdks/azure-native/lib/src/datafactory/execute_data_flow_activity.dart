// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency.dart';
import 'activity_policy.dart';
import 'continuation_settings_reference.dart';
import 'data_flow_reference.dart';
import 'data_flow_staging_info.dart';
import 'execute_data_flow_activity_type_properties_compute.dart';
import 'integration_runtime_reference.dart';
import 'linked_service_reference.dart';
import 'user_property.dart';

/// Execute data flow activity.
class const ExecuteDataFlowActivity({
  /// Compute properties for data flow activity.
  final pulumi.Input<ExecuteDataFlowActivityTypePropertiesCompute?>? compute,

  /// Continuation settings for execute data flow activity.
  final pulumi.Input<ContinuationSettingsReference?>? continuationSettings,

  /// Continue on error setting used for data flow execution. Enables processing to continue if a sink fails. Type: boolean (or Expression with resultType boolean)
  final pulumi.Input<dynamic>? continueOnError,

  /// Data flow reference.
  required final pulumi.Input<DataFlowReference> dataFlow,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependency>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// The integration runtime reference.
  final pulumi.Input<IntegrationRuntimeReference?>? integrationRuntime,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReference?>? linkedServiceName,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<dynamic>? onInactiveMarkAs,

  /// Activity policy.
  final pulumi.Input<ActivityPolicy?>? policy,

  /// Concurrent run setting used for data flow execution. Allows sinks with the same save order to be processed concurrently. Type: boolean (or Expression with resultType boolean)
  final pulumi.Input<dynamic>? runConcurrently,

  /// Specify number of parallel staging for sources applicable to the sink. Type: integer (or Expression with resultType integer)
  final pulumi.Input<dynamic>? sourceStagingConcurrency,

  /// Staging info for execute data flow activity.
  final pulumi.Input<DataFlowStagingInfo?>? staging,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<dynamic>? state,

  /// Trace level setting used for data flow monitoring output. Supported values are: 'coarse', 'fine', and 'none'. Type: string (or Expression with resultType string)
  final pulumi.Input<dynamic>? traceLevel,

  /// Type of activity.
  /// Expected value is 'ExecuteDataFlow'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserProperty>?>? userProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compute':
          ?pulumi.Input.mapOptionalInputValue<
            ExecuteDataFlowActivityTypePropertiesCompute,
            Map<String, dynamic>
          >(compute, (value) => value.toMap()),
      'continuationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ContinuationSettingsReference,
            Map<String, dynamic>
          >(continuationSettings, (value) => value.toMap()),
      'continueOnError': ?continueOnError,
      'dataFlow':
          pulumi.Input.mapInputValue<DataFlowReference, Map<String, dynamic>>(
            dataFlow,
            (value) => value.toMap(),
          ),
      'dependsOn':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActivityDependency>,
            List<Map<String, dynamic>>
          >(
            dependsOn,
            (value) =>
                pulumi.Input.encodeList<
                  ActivityDependency,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'integrationRuntime':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationRuntimeReference,
            Map<String, dynamic>
          >(integrationRuntime, (value) => value.toMap()),
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReference,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicy,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'runConcurrently': ?runConcurrently,
      'sourceStagingConcurrency': ?sourceStagingConcurrency,
      'staging':
          ?pulumi.Input.mapOptionalInputValue<
            DataFlowStagingInfo,
            Map<String, dynamic>
          >(staging, (value) => value.toMap()),
      'state': ?state,
      'traceLevel': ?traceLevel,
      'type': type,
      'userProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserProperty>,
            List<Map<String, dynamic>>
          >(
            userProperties,
            (value) =>
                pulumi.Input.encodeList<UserProperty, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compute: pulumi.decodeOptionalObjectInput(
        map['compute'],
        ExecuteDataFlowActivityTypePropertiesCompute.fromMap,
      ),
      continuationSettings: pulumi.decodeOptionalObjectInput(
        map['continuationSettings'],
        ContinuationSettingsReference.fromMap,
      ),
      continueOnError: pulumi.decodeOptionalInput(
        map['continueOnError'],
        (value) => value,
      ),
      dataFlow: pulumi.decodeObjectInput(
        map['dataFlow'],
        DataFlowReference.fromMap,
      ),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) => pulumi.decodeObjectList(value, ActivityDependency.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      integrationRuntime: pulumi.decodeOptionalObjectInput(
        map['integrationRuntime'],
        IntegrationRuntimeReference.fromMap,
      ),
      linkedServiceName: pulumi.decodeOptionalObjectInput(
        map['linkedServiceName'],
        LinkedServiceReference.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        (value) => value,
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicy.fromMap,
      ),
      runConcurrently: pulumi.decodeOptionalInput(
        map['runConcurrently'],
        (value) => value,
      ),
      sourceStagingConcurrency: pulumi.decodeOptionalInput(
        map['sourceStagingConcurrency'],
        (value) => value,
      ),
      staging: pulumi.decodeOptionalObjectInput(
        map['staging'],
        DataFlowStagingInfo.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      traceLevel: pulumi.decodeOptionalInput(
        map['traceLevel'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserProperty.fromMap),
      ),
    );
  }
}
