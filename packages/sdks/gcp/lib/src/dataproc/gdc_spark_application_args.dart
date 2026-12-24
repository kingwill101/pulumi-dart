// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gdc_spark_application_pyspark_application_config.dart';
import 'gdc_spark_application_spark_application_config.dart';
import 'gdc_spark_application_spark_rapplication_config.dart';
import 'gdc_spark_application_spark_sql_application_config.dart';

/// {@template pulumi_dataproc_gdc_spark_application_gdc_spark_application_args_doc}
/// The set of arguments for GdcSparkApplication.
/// {@endtemplate}
/// {@macro pulumi_dataproc_gdc_spark_application_gdc_spark_application_args_doc}
class const GdcSparkApplicationArgs({
  /// The annotations to associate with this application. Annotations may be used to store client information, but are not used by the server.
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// An ApplicationEnvironment from which to inherit configuration properties.
  final pulumi.Input<String?>? applicationEnvironment,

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

  /// The labels to associate with this application. Labels may be used for filtering and billing tracking.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location of the spark application.
  required final pulumi.Input<String> location,

  /// The Kubernetes namespace in which to create the application. This namespace must already exist on the cluster.
  final pulumi.Input<String?>? namespace,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// application-specific properties.
  final pulumi.Input<Map<String, String>?>? properties,

  /// Represents the PySparkApplicationConfig.
  /// Structure is documented below.
  final pulumi.Input<GdcSparkApplicationPysparkApplicationConfig?>?
  pysparkApplicationConfig,

  /// The id of the service instance to which this spark application belongs.
  required final pulumi.Input<String> serviceinstance,

  /// Represents the SparkApplicationConfig.
  /// Structure is documented below.
  final pulumi.Input<GdcSparkApplicationSparkApplicationConfig?>?
  sparkApplicationConfig,

  /// The id of the application
  required final pulumi.Input<String> sparkApplicationId,

  /// Represents the SparkRApplicationConfig.
  /// Structure is documented below.
  final pulumi.Input<GdcSparkApplicationSparkRApplicationConfig?>?
  sparkRApplicationConfig,

  /// Represents the SparkRApplicationConfig.
  /// Structure is documented below.
  final pulumi.Input<GdcSparkApplicationSparkSqlApplicationConfig?>?
  sparkSqlApplicationConfig,

  /// The Dataproc version of this application.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'applicationEnvironment': ?applicationEnvironment,
      'deletionPolicy': ?deletionPolicy,
      'dependencyImages': ?dependencyImages,
      'displayName': ?displayName,
      'labels': ?labels,
      'location': location,
      'namespace': ?namespace,
      'project': ?project,
      'properties': ?properties,
      'pysparkApplicationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GdcSparkApplicationPysparkApplicationConfig,
            Map<String, dynamic>
          >(pysparkApplicationConfig, (value) => value.toMap()),
      'serviceinstance': serviceinstance,
      'sparkApplicationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GdcSparkApplicationSparkApplicationConfig,
            Map<String, dynamic>
          >(sparkApplicationConfig, (value) => value.toMap()),
      'sparkApplicationId': sparkApplicationId,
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
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      pysparkApplicationConfig: pulumi.decodeOptionalObjectInput(
        map['pysparkApplicationConfig'],
        GdcSparkApplicationPysparkApplicationConfig.fromMap,
      ),
      serviceinstance: pulumi.decodeInput(
        map['serviceinstance'],
        pulumi.decodeString,
      ),
      sparkApplicationConfig: pulumi.decodeOptionalObjectInput(
        map['sparkApplicationConfig'],
        GdcSparkApplicationSparkApplicationConfig.fromMap,
      ),
      sparkApplicationId: pulumi.decodeInput(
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
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
