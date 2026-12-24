// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency_response.dart';
import 'activity_policy_response.dart';
import 'big_data_pool_parametrization_reference_response.dart';
import 'linked_service_reference_response.dart';
import 'spark_configuration_parametrization_reference_response.dart';
import 'synapse_spark_job_reference_response.dart';
import 'user_property_response.dart';

/// Execute spark job activity.
class const SynapseSparkJobDefinitionActivityResponse({
  /// User specified arguments to SynapseSparkJobDefinitionActivity.
  final pulumi.Input<List<dynamic>?>? arguments,

  /// The fully-qualified identifier or the main class that is in the main definition file, which will override the 'className' of the spark job definition you provide. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? className,

  /// Spark configuration properties, which will override the 'conf' of the spark job definition you provide.
  final pulumi.Input<dynamic>? conf,

  /// The type of the spark config.
  final pulumi.Input<String?>? configurationType,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependencyResponse>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Number of core and memory to be used for driver allocated in the specified Spark pool for the job, which will be used for overriding 'driverCores' and 'driverMemory' of the spark job definition you provide. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? driverSize,

  /// Number of core and memory to be used for executors allocated in the specified Spark pool for the job, which will be used for overriding 'executorCores' and 'executorMemory' of the spark job definition you provide. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? executorSize,

  /// The main file used for the job, which will override the 'file' of the spark job definition you provide. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? file,

  /// (Deprecated. Please use pythonCodeReference and filesV2) Additional files used for reference in the main definition file, which will override the 'files' of the spark job definition you provide.
  final pulumi.Input<List<dynamic>?>? files,

  /// Additional files used for reference in the main definition file, which will override the 'jars' and 'files' of the spark job definition you provide.
  final pulumi.Input<List<dynamic>?>? filesV2,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReferenceResponse?>? linkedServiceName,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Number of executors to launch for this job, which will override the 'numExecutors' of the spark job definition you provide. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? numExecutors,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<String?>? onInactiveMarkAs,

  /// Activity policy.
  final pulumi.Input<ActivityPolicyResponse?>? policy,

  /// Additional python code files used for reference in the main definition file, which will override the 'pyFiles' of the spark job definition you provide.
  final pulumi.Input<List<dynamic>?>? pythonCodeReference,

  /// Scanning subfolders from the root folder of the main definition file, these files will be added as reference files. The folders named 'jars', 'pyFiles', 'files' or 'archives' will be scanned, and the folders name are case sensitive. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? scanFolder,

  /// Spark configuration property.
  final pulumi.Input<dynamic>? sparkConfig,

  /// Synapse spark job reference.
  required final pulumi.Input<SynapseSparkJobReferenceResponse> sparkJob,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<String?>? state,

  /// The name of the big data pool which will be used to execute the spark batch job, which will override the 'targetBigDataPool' of the spark job definition you provide.
  final pulumi.Input<BigDataPoolParametrizationReferenceResponse?>?
  targetBigDataPool,

  /// The spark configuration of the spark job.
  final pulumi.Input<SparkConfigurationParametrizationReferenceResponse?>?
  targetSparkConfiguration,

  /// Type of activity.
  /// Expected value is 'SparkJob'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserPropertyResponse>?>? userProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arguments': ?arguments,
      'className': ?className,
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
      'file': ?file,
      'files': ?files,
      'filesV2': ?filesV2,
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'name': name,
      'numExecutors': ?numExecutors,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicyResponse,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'pythonCodeReference': ?pythonCodeReference,
      'scanFolder': ?scanFolder,
      'sparkConfig': ?sparkConfig,
      'sparkJob':
          pulumi.Input.mapInputValue<
            SynapseSparkJobReferenceResponse,
            Map<String, dynamic>
          >(sparkJob, (value) => value.toMap()),
      'state': ?state,
      'targetBigDataPool':
          ?pulumi.Input.mapOptionalInputValue<
            BigDataPoolParametrizationReferenceResponse,
            Map<String, dynamic>
          >(targetBigDataPool, (value) => value.toMap()),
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
      arguments: pulumi.decodeOptionalInput(
        map['arguments'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      className: pulumi.decodeOptionalInput(map['className'], (value) => value),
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
      file: pulumi.decodeOptionalInput(map['file'], (value) => value),
      files: pulumi.decodeOptionalInput(
        map['files'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      filesV2: pulumi.decodeOptionalInput(
        map['filesV2'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      linkedServiceName: pulumi.decodeOptionalObjectInput(
        map['linkedServiceName'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      numExecutors: pulumi.decodeOptionalInput(
        map['numExecutors'],
        (value) => value,
      ),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicyResponse.fromMap,
      ),
      pythonCodeReference: pulumi.decodeOptionalInput(
        map['pythonCodeReference'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      scanFolder: pulumi.decodeOptionalInput(
        map['scanFolder'],
        (value) => value,
      ),
      sparkConfig: pulumi.decodeOptionalInput(
        map['sparkConfig'],
        (value) => value,
      ),
      sparkJob: pulumi.decodeObjectInput(
        map['sparkJob'],
        SynapseSparkJobReferenceResponse.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      targetBigDataPool: pulumi.decodeOptionalObjectInput(
        map['targetBigDataPool'],
        BigDataPoolParametrizationReferenceResponse.fromMap,
      ),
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
