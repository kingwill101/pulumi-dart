// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_function_event_trigger.dart';
import 'get_function_on_deploy_update_policy.dart';
import 'get_function_secret_environment_variable.dart';
import 'get_function_secret_volume.dart';
import 'get_function_source_repository.dart';

/// Result data returned by getFunction.
class const GetFunctionResult({
  final List<Map<String, dynamic>>? automaticUpdatePolicies,

  /// Available memory (in MB) to the function.
  final int? availableMemoryMb,
  final Map<String, String>? buildEnvironmentVariables,
  final String? buildServiceAccount,
  final String? buildWorkerPool,
  final String? deletionPolicy,

  /// Description of the function.
  final String? description,
  final String? dockerRegistry,
  final String? dockerRepository,
  final Map<String, String>? effectiveLabels,

  /// Name of a JavaScript function that will be executed when the Google Cloud Function is triggered.
  final String? entryPoint,
  final Map<String, String>? environmentVariables,

  /// A source that fires events in response to a condition in another service. Structure is documented below.
  final List<GetFunctionEventTrigger>? eventTriggers,
  final String? httpsTriggerSecurityLevel,

  /// If function is triggered by HTTP, trigger URL is set here.
  final String? httpsTriggerUrl,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Controls what traffic can reach the function.
  final String? ingressSettings,
  final String? kmsKeyName,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final Map<String, String>? labels,

  /// The limit on the maximum number of function instances that may coexist at a given time. If unset or set to `0`, the API default will be used.
  final int? maxInstances,
  final int? minInstances,

  /// The name of the Cloud Function.
  final String? name,
  final List<GetFunctionOnDeployUpdatePolicy>? onDeployUpdatePolicies,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final String? region,

  /// The runtime in which the function is running.
  final String? runtime,
  final List<GetFunctionSecretEnvironmentVariable>? secretEnvironmentVariables,
  final List<GetFunctionSecretVolume>? secretVolumes,

  /// The service account email to be assumed by the cloud function.
  final String? serviceAccountEmail,

  /// The GCS bucket containing the zip archive which contains the function.
  final String? sourceArchiveBucket,

  /// The source archive object (file) in archive bucket.
  final String? sourceArchiveObject,

  /// The URL of the Cloud Source Repository that the function is deployed from. Structure is documented below.
  final List<GetFunctionSourceRepository>? sourceRepositories,
  final String? status,

  /// Function execution timeout (in seconds).
  final int? timeout,

  /// If function is triggered by HTTP, this boolean is set.
  final bool? triggerHttp,
  final String? versionId,

  /// The VPC Network Connector that this cloud function can connect to.
  final String? vpcConnector,

  /// The egress settings for the connector, controlling what traffic is diverted through it.
  final String? vpcConnectorEgressSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticUpdatePolicies': ?automaticUpdatePolicies,
      'availableMemoryMb': ?availableMemoryMb,
      'buildEnvironmentVariables': ?buildEnvironmentVariables,
      'buildServiceAccount': ?buildServiceAccount,
      'buildWorkerPool': ?buildWorkerPool,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'dockerRegistry': ?dockerRegistry,
      'dockerRepository': ?dockerRepository,
      'effectiveLabels': ?effectiveLabels,
      'entryPoint': ?entryPoint,
      'environmentVariables': ?environmentVariables,
      'eventTriggers': ?switch (eventTriggers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFunctionEventTrigger,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'httpsTriggerSecurityLevel': ?httpsTriggerSecurityLevel,
      'httpsTriggerUrl': ?httpsTriggerUrl,
      'id': ?id,
      'ingressSettings': ?ingressSettings,
      'kmsKeyName': ?kmsKeyName,
      'labels': ?labels,
      'maxInstances': ?maxInstances,
      'minInstances': ?minInstances,
      'name': ?name,
      'onDeployUpdatePolicies': ?switch (onDeployUpdatePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFunctionOnDeployUpdatePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'region': ?region,
      'runtime': ?runtime,
      'secretEnvironmentVariables': ?switch (secretEnvironmentVariables) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFunctionSecretEnvironmentVariable,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'secretVolumes': ?switch (secretVolumes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFunctionSecretVolume,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'serviceAccountEmail': ?serviceAccountEmail,
      'sourceArchiveBucket': ?sourceArchiveBucket,
      'sourceArchiveObject': ?sourceArchiveObject,
      'sourceRepositories': ?switch (sourceRepositories) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFunctionSourceRepository,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'timeout': ?timeout,
      'triggerHttp': ?triggerHttp,
      'versionId': ?versionId,
      'vpcConnector': ?vpcConnector,
      'vpcConnectorEgressSettings': ?vpcConnectorEgressSettings,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticUpdatePolicies: pulumi.decodeOptional(
        map['automaticUpdatePolicies'],
        (value) => pulumi.decodeList(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
      availableMemoryMb: pulumi.decodeOptional(
        map['availableMemoryMb'],
        pulumi.decodeInt,
      ),
      buildEnvironmentVariables: pulumi.decodeOptional(
        map['buildEnvironmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      buildServiceAccount: pulumi.decodeOptional(
        map['buildServiceAccount'],
        pulumi.decodeString,
      ),
      buildWorkerPool: pulumi.decodeOptional(
        map['buildWorkerPool'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      dockerRegistry: pulumi.decodeOptional(
        map['dockerRegistry'],
        pulumi.decodeString,
      ),
      dockerRepository: pulumi.decodeOptional(
        map['dockerRepository'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      entryPoint: pulumi.decodeOptional(map['entryPoint'], pulumi.decodeString),
      environmentVariables: pulumi.decodeOptional(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      eventTriggers: pulumi.decodeOptional(
        map['eventTriggers'],
        (value) =>
            pulumi.decodeObjectList(value, GetFunctionEventTrigger.fromMap),
      ),
      httpsTriggerSecurityLevel: pulumi.decodeOptional(
        map['httpsTriggerSecurityLevel'],
        pulumi.decodeString,
      ),
      httpsTriggerUrl: pulumi.decodeOptional(
        map['httpsTriggerUrl'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ingressSettings: pulumi.decodeOptional(
        map['ingressSettings'],
        pulumi.decodeString,
      ),
      kmsKeyName: pulumi.decodeOptional(map['kmsKeyName'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      maxInstances: pulumi.decodeOptional(
        map['maxInstances'],
        pulumi.decodeInt,
      ),
      minInstances: pulumi.decodeOptional(
        map['minInstances'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      onDeployUpdatePolicies: pulumi.decodeOptional(
        map['onDeployUpdatePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFunctionOnDeployUpdatePolicy.fromMap,
        ),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      runtime: pulumi.decodeOptional(map['runtime'], pulumi.decodeString),
      secretEnvironmentVariables: pulumi.decodeOptional(
        map['secretEnvironmentVariables'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFunctionSecretEnvironmentVariable.fromMap,
        ),
      ),
      secretVolumes: pulumi.decodeOptional(
        map['secretVolumes'],
        (value) =>
            pulumi.decodeObjectList(value, GetFunctionSecretVolume.fromMap),
      ),
      serviceAccountEmail: pulumi.decodeOptional(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      sourceArchiveBucket: pulumi.decodeOptional(
        map['sourceArchiveBucket'],
        pulumi.decodeString,
      ),
      sourceArchiveObject: pulumi.decodeOptional(
        map['sourceArchiveObject'],
        pulumi.decodeString,
      ),
      sourceRepositories: pulumi.decodeOptional(
        map['sourceRepositories'],
        (value) =>
            pulumi.decodeObjectList(value, GetFunctionSourceRepository.fromMap),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      timeout: pulumi.decodeOptional(map['timeout'], pulumi.decodeInt),
      triggerHttp: pulumi.decodeOptional(map['triggerHttp'], pulumi.decodeBool),
      versionId: pulumi.decodeOptional(map['versionId'], pulumi.decodeString),
      vpcConnector: pulumi.decodeOptional(
        map['vpcConnector'],
        pulumi.decodeString,
      ),
      vpcConnectorEgressSettings: pulumi.decodeOptional(
        map['vpcConnectorEgressSettings'],
        pulumi.decodeString,
      ),
    );
  }
}
