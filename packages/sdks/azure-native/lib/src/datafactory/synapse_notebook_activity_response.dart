// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency_response.dart';
import 'activity_policy_response.dart';
import 'big_data_pool_parametrization_reference_response.dart';
import 'linked_service_reference_response.dart';
import 'notebook_parameter_response.dart';
import 'spark_configuration_parametrization_reference_response.dart';
import 'synapse_notebook_reference_response.dart';
import 'user_property_response.dart';

/// Execute Synapse notebook activity.
class const SynapseNotebookActivityResponse({
  /// Spark configuration properties, which will override the 'conf' of the notebook you provide.
  final pulumi.Input<dynamic>? conf,

  /// The type of the spark config.
  final pulumi.Input<String?>? configurationType,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependencyResponse>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Number of core and memory to be used for driver allocated in the specified Spark pool for the session, which will be used for overriding 'driverCores' and 'driverMemory' of the notebook you provide. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? driverSize,

  /// Number of core and memory to be used for executors allocated in the specified Spark pool for the session, which will be used for overriding 'executorCores' and 'executorMemory' of the notebook you provide. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? executorSize,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReferenceResponse?>? linkedServiceName,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Synapse notebook reference.
  required final pulumi.Input<SynapseNotebookReferenceResponse> notebook,

  /// Number of executors to launch for this session, which will override the 'numExecutors' of the notebook you provide. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? numExecutors,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<String?>? onInactiveMarkAs,

  /// Notebook parameters.
  final pulumi.Input<Map<String, NotebookParameterResponse>?>? parameters,

  /// Activity policy.
  final pulumi.Input<ActivityPolicyResponse?>? policy,

  /// Spark configuration property.
  final pulumi.Input<dynamic>? sparkConfig,

  /// The name of the big data pool which will be used to execute the notebook.
  final pulumi.Input<BigDataPoolParametrizationReferenceResponse?>? sparkPool,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<String?>? state,

  /// The spark configuration of the spark job.
  final pulumi.Input<SparkConfigurationParametrizationReferenceResponse?>?
  targetSparkConfiguration,

  /// Type of activity.
  /// Expected value is 'SynapseNotebook'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserPropertyResponse>?>? userProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conf': ?conf,
      'configurationType': ?configurationType,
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
      'driverSize': ?driverSize,
      'executorSize': ?executorSize,
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'name': name,
      'notebook':
          pulumi.Input.mapInputValue<
            SynapseNotebookReferenceResponse,
            Map<String, dynamic>
          >(notebook, (value) => value.toMap()),
      'numExecutors': ?numExecutors,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, NotebookParameterResponse>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  NotebookParameterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicyResponse,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'sparkConfig': ?sparkConfig,
      'sparkPool':
          ?pulumi.Input.mapOptionalInputValue<
            BigDataPoolParametrizationReferenceResponse,
            Map<String, dynamic>
          >(sparkPool, (value) => value.toMap()),
      'state': ?state,
      'targetSparkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SparkConfigurationParametrizationReferenceResponse,
            Map<String, dynamic>
          >(targetSparkConfiguration, (value) => value.toMap()),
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
      conf: pulumi.decodeOptionalInput(map['conf'], (value) => value),
      configurationType: pulumi.decodeOptionalInput(
        map['configurationType'],
        pulumi.decodeString,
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
      driverSize: pulumi.decodeOptionalInput(
        map['driverSize'],
        (value) => value,
      ),
      executorSize: pulumi.decodeOptionalInput(
        map['executorSize'],
        (value) => value,
      ),
      linkedServiceName: pulumi.decodeOptionalObjectInput(
        map['linkedServiceName'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      notebook: pulumi.decodeObjectInput(
        map['notebook'],
        SynapseNotebookReferenceResponse.fromMap,
      ),
      numExecutors: pulumi.decodeOptionalInput(
        map['numExecutors'],
        (value) => value,
      ),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, NotebookParameterResponse.fromMap),
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicyResponse.fromMap,
      ),
      sparkConfig: pulumi.decodeOptionalInput(
        map['sparkConfig'],
        (value) => value,
      ),
      sparkPool: pulumi.decodeOptionalObjectInput(
        map['sparkPool'],
        BigDataPoolParametrizationReferenceResponse.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      targetSparkConfiguration: pulumi.decodeOptionalObjectInput(
        map['targetSparkConfiguration'],
        SparkConfigurationParametrizationReferenceResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserPropertyResponse.fromMap),
      ),
    );
  }
}
