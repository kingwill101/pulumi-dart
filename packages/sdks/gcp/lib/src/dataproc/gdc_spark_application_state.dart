// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gdc_spark_application_pyspark_application_config.dart';
import 'gdc_spark_application_spark_application_config.dart';
import 'gdc_spark_application_spark_rapplication_config.dart';
import 'gdc_spark_application_spark_sql_application_config.dart';

/// Input properties used for looking up and filtering GdcSparkApplication resources.
class const GdcSparkApplicationState({
  /// The annotations to associate with this application. Annotations may be used to store client information, but are not used by the server.
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// An ApplicationEnvironment from which to inherit configuration properties.
  final pulumi.Input<String?>? applicationEnvironment,

  /// The timestamp when the resource was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// List of container image uris for additional file dependencies. Dependent files are sequentially copied from each image. If a file with the same name exists in 2 images then the file from later image is used.
  final pulumi.Input<List<String>?>? dependencyImages,

  /// User-provided human-readable name to be used in user interfaces.
  final pulumi.Input<String?>? displayName,

  /// All of annotations (key/value pairs) present on the resource in GCP, including the annotations configured through Terraform, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveAnnotations,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// The labels to associate with this application. Labels may be used for filtering and billing tracking.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location of the spark application.
  final pulumi.Input<String?>? location,

  /// URL for a monitoring UI for this application (for eventual Spark PHS/UI support) Out of scope for private GA
  final pulumi.Input<String?>? monitoringEndpoint,

  /// Identifier. The name of the application. Format: projects/{project}/locations/{location}/serviceInstances/{service_instance}/sparkApplications/{application}
  final pulumi.Input<String?>? name,

  /// The Kubernetes namespace in which to create the application. This namespace must already exist on the cluster.
  final pulumi.Input<String?>? namespace,

  /// An HCFS URI pointing to the location of stdout and stdout of the application Mainly useful for Pantheon and gcloud Not in scope for private GA
  final pulumi.Input<String?>? outputUri,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// application-specific properties.
  final pulumi.Input<Map<String, String>?>? properties,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Represents the PySparkApplicationConfig.
  /// Structure is documented below.
  final pulumi.Input<GdcSparkApplicationPysparkApplicationConfig?>?
  pysparkApplicationConfig,

  /// Whether the application is currently reconciling. True if the current state of the resource does not match the intended state, and the system is working to reconcile them, whether or not the change was user initiated.
  final pulumi.Input<bool?>? reconciling,

  /// The id of the service instance to which this spark application belongs.
  final pulumi.Input<String?>? serviceinstance,

  /// Represents the SparkApplicationConfig.
  /// Structure is documented below.
  final pulumi.Input<GdcSparkApplicationSparkApplicationConfig?>?
  sparkApplicationConfig,

  /// The id of the application
  final pulumi.Input<String?>? sparkApplicationId,

  /// Represents the SparkRApplicationConfig.
  /// Structure is documented below.
  final pulumi.Input<GdcSparkApplicationSparkRApplicationConfig?>?
  sparkRApplicationConfig,

  /// Represents the SparkRApplicationConfig.
  /// Structure is documented below.
  final pulumi.Input<GdcSparkApplicationSparkSqlApplicationConfig?>?
  sparkSqlApplicationConfig,

  /// The current state.
  /// Possible values:
  /// * `STATE_UNSPECIFIED`
  /// * `PENDING`
  /// * `RUNNING`
  /// * `CANCELLING`
  /// * `CANCELLED`
  /// * `SUCCEEDED`
  /// * `FAILED`
  final pulumi.Input<String?>? state,

  /// A message explaining the current state.
  final pulumi.Input<String?>? stateMessage,

  /// System generated unique identifier for this application, formatted as UUID4.
  final pulumi.Input<String?>? uid,

  /// The timestamp when the resource was most recently updated.
  final pulumi.Input<String?>? updateTime,

  /// The Dataproc version of this application.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'applicationEnvironment': ?applicationEnvironment,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'dependencyImages': ?dependencyImages,
      'displayName': ?displayName,
      'effectiveAnnotations': ?effectiveAnnotations,
      'effectiveLabels': ?effectiveLabels,
      'labels': ?labels,
      'location': ?location,
      'monitoringEndpoint': ?monitoringEndpoint,
      'name': ?name,
      'namespace': ?namespace,
      'outputUri': ?outputUri,
      'project': ?project,
      'properties': ?properties,
      'pulumiLabels': ?pulumiLabels,
      'pysparkApplicationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GdcSparkApplicationPysparkApplicationConfig,
            Map<String, dynamic>
          >(pysparkApplicationConfig, (value) => value.toMap()),
      'reconciling': ?reconciling,
      'serviceinstance': ?serviceinstance,
      'sparkApplicationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GdcSparkApplicationSparkApplicationConfig,
            Map<String, dynamic>
          >(sparkApplicationConfig, (value) => value.toMap()),
      'sparkApplicationId': ?sparkApplicationId,
      'sparkRApplicationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GdcSparkApplicationSparkRApplicationConfig,
            Map<String, dynamic>
          >(sparkRApplicationConfig, (value) => value.toMap()),
      'sparkSqlApplicationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GdcSparkApplicationSparkSqlApplicationConfig,
            Map<String, dynamic>
          >(sparkSqlApplicationConfig, (value) => value.toMap()),
      'state': ?state,
      'stateMessage': ?stateMessage,
      'uid': ?uid,
      'updateTime': ?updateTime,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      applicationEnvironment: pulumi.decodeOptionalInput(
        map['applicationEnvironment'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      dependencyImages: pulumi.decodeOptionalInput(
        map['dependencyImages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveAnnotations: pulumi.decodeOptionalInput(
        map['effectiveAnnotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      monitoringEndpoint: pulumi.decodeOptionalInput(
        map['monitoringEndpoint'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      outputUri: pulumi.decodeOptionalInput(
        map['outputUri'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      pysparkApplicationConfig: pulumi.decodeOptionalObjectInput(
        map['pysparkApplicationConfig'],
        GdcSparkApplicationPysparkApplicationConfig.fromMap,
      ),
      reconciling: pulumi.decodeOptionalInput(
        map['reconciling'],
        pulumi.decodeBool,
      ),
      serviceinstance: pulumi.decodeOptionalInput(
        map['serviceinstance'],
        pulumi.decodeString,
      ),
      sparkApplicationConfig: pulumi.decodeOptionalObjectInput(
        map['sparkApplicationConfig'],
        GdcSparkApplicationSparkApplicationConfig.fromMap,
      ),
      sparkApplicationId: pulumi.decodeOptionalInput(
        map['sparkApplicationId'],
        pulumi.decodeString,
      ),
      sparkRApplicationConfig: pulumi.decodeOptionalObjectInput(
        map['sparkRApplicationConfig'],
        GdcSparkApplicationSparkRApplicationConfig.fromMap,
      ),
      sparkSqlApplicationConfig: pulumi.decodeOptionalObjectInput(
        map['sparkSqlApplicationConfig'],
        GdcSparkApplicationSparkSqlApplicationConfig.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      stateMessage: pulumi.decodeOptionalInput(
        map['stateMessage'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
