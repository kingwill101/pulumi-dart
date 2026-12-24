// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency.dart';
import 'activity_policy.dart';
import 'big_data_pool_parametrization_reference.dart';
import 'linked_service_reference.dart';
import 'notebook_parameter.dart';
import 'spark_configuration_parametrization_reference.dart';
import 'synapse_notebook_reference.dart';
import 'user_property.dart';

/// Execute Synapse notebook activity.
class const SynapseNotebookActivity({
  /// Spark configuration properties, which will override the 'conf' of the notebook you provide.
  final pulumi.Input<dynamic>? conf,

  /// The type of the spark config.
  final pulumi.Input<dynamic>? configurationType,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependency>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Number of core and memory to be used for driver allocated in the specified Spark pool for the session, which will be used for overriding 'driverCores' and 'driverMemory' of the notebook you provide. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? driverSize,

  /// Number of core and memory to be used for executors allocated in the specified Spark pool for the session, which will be used for overriding 'executorCores' and 'executorMemory' of the notebook you provide. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? executorSize,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReference?>? linkedServiceName,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Synapse notebook reference.
  required final pulumi.Input<SynapseNotebookReference> notebook,

  /// Number of executors to launch for this session, which will override the 'numExecutors' of the notebook you provide. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? numExecutors,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<dynamic>? onInactiveMarkAs,

  /// Notebook parameters.
  final pulumi.Input<Map<String, NotebookParameter>?>? parameters,

  /// Activity policy.
  final pulumi.Input<ActivityPolicy?>? policy,

  /// Spark configuration property.
  final pulumi.Input<dynamic>? sparkConfig,

  /// The name of the big data pool which will be used to execute the notebook.
  final pulumi.Input<BigDataPoolParametrizationReference?>? sparkPool,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<dynamic>? state,

  /// The spark configuration of the spark job.
  final pulumi.Input<SparkConfigurationParametrizationReference?>?
  targetSparkConfiguration,

  /// Type of activity.
  /// Expected value is 'SynapseNotebook'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserProperty>?>? userProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conf': ?conf,
      'configurationType': ?configurationType,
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
      'driverSize': ?driverSize,
      'executorSize': ?executorSize,
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReference,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'name': name,
      'notebook':
          pulumi.Input.mapInputValue<
            SynapseNotebookReference,
            Map<String, dynamic>
          >(notebook, (value) => value.toMap()),
      'numExecutors': ?numExecutors,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, NotebookParameter>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  NotebookParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicy,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'sparkConfig': ?sparkConfig,
      'sparkPool':
          ?pulumi.Input.mapOptionalInputValue<
            BigDataPoolParametrizationReference,
            Map<String, dynamic>
          >(sparkPool, (value) => value.toMap()),
      'state': ?state,
      'targetSparkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SparkConfigurationParametrizationReference,
            Map<String, dynamic>
          >(targetSparkConfiguration, (value) => value.toMap()),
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
      conf: pulumi.decodeOptionalInput(map['conf'], (value) => value),
      configurationType: pulumi.decodeOptionalInput(
        map['configurationType'],
        (value) => value,
      ),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) => pulumi.decodeObjectList(value, ActivityDependency.fromMap),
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
        LinkedServiceReference.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      notebook: pulumi.decodeObjectInput(
        map['notebook'],
        SynapseNotebookReference.fromMap,
      ),
      numExecutors: pulumi.decodeOptionalInput(
        map['numExecutors'],
        (value) => value,
      ),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        (value) => value,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(value, NotebookParameter.fromMap),
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicy.fromMap,
      ),
      sparkConfig: pulumi.decodeOptionalInput(
        map['sparkConfig'],
        (value) => value,
      ),
      sparkPool: pulumi.decodeOptionalObjectInput(
        map['sparkPool'],
        BigDataPoolParametrizationReference.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      targetSparkConfiguration: pulumi.decodeOptionalObjectInput(
        map['targetSparkConfiguration'],
        SparkConfigurationParametrizationReference.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserProperty.fromMap),
      ),
    );
  }
}
