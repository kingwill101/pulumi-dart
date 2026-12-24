// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gdc_application_environment_spark_application_environment_config.dart';

/// {@template pulumi_dataproc_gdc_application_environment_gdc_application_environment_args_doc}
/// The set of arguments for GdcApplicationEnvironment.
/// {@endtemplate}
/// {@macro pulumi_dataproc_gdc_application_environment_gdc_application_environment_args_doc}
class const GdcApplicationEnvironmentArgs({
  /// The annotations to associate with this application environment. Annotations may be used to store client information, but are not used by the server.
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// The id of the application environment
  final pulumi.Input<String?>? applicationEnvironmentId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// User-provided human-readable name to be used in user interfaces.
  final pulumi.Input<String?>? displayName,

  /// The labels to associate with this application environment. Labels may be used for filtering and billing tracking.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The location of the application environment
  required final pulumi.Input<String> location,

  /// The name of the namespace in which to create this ApplicationEnvironment. This namespace must already exist in the cluster
  final pulumi.Input<String?>? namespace,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The id of the service instance to which this application environment belongs.
  required final pulumi.Input<String> serviceinstance,

  /// Represents the SparkApplicationEnvironmentConfig.
  /// Structure is documented below.
  final pulumi.Input<
    GdcApplicationEnvironmentSparkApplicationEnvironmentConfig?
  >?
  sparkApplicationEnvironmentConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'applicationEnvironmentId': ?applicationEnvironmentId,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'labels': ?labels,
      'location': location,
      'namespace': ?namespace,
      'project': ?project,
      'serviceinstance': serviceinstance,
      'sparkApplicationEnvironmentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GdcApplicationEnvironmentSparkApplicationEnvironmentConfig,
            Map<String, dynamic>
          >(sparkApplicationEnvironmentConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      applicationEnvironmentId: pulumi.decodeOptionalInput(
        map['applicationEnvironmentId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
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
      serviceinstance: pulumi.decodeInput(
        map['serviceinstance'],
        pulumi.decodeString,
      ),
      sparkApplicationEnvironmentConfig: pulumi.decodeOptionalObjectInput(
        map['sparkApplicationEnvironmentConfig'],
        GdcApplicationEnvironmentSparkApplicationEnvironmentConfig.fromMap,
      ),
    );
  }
}
