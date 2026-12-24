// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gdc_service_instance_gdce_cluster.dart';

/// {@template pulumi_dataproc_gdc_service_instance_gdc_service_instance_args_doc}
/// The set of arguments for GdcServiceInstance.
/// {@endtemplate}
/// {@macro pulumi_dataproc_gdc_service_instance_gdc_service_instance_args_doc}
class const GdcServiceInstanceArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// User-provided human-readable name to be used in user interfaces.
  final pulumi.Input<String?>? displayName,

  /// Gdce cluster information.
  /// Structure is documented below.
  final pulumi.Input<GdcServiceInstanceGdceCluster?>? gdceCluster,

  /// The labels to associate with this service instance. Labels may be used for filtering and billing tracking.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Location of the resource.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Requested service account to associate with ServiceInstance.
  final pulumi.Input<String?>? serviceAccount,

  /// Id of the service instance.
  required final pulumi.Input<String> serviceInstanceId,

  /// Spark-specific service instance configuration.
  final pulumi.Input<Map<String, dynamic>?>? sparkServiceInstanceConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'gdceCluster':
          ?pulumi.Input.mapOptionalInputValue<
            GdcServiceInstanceGdceCluster,
            Map<String, dynamic>
          >(gdceCluster, (value) => value.toMap()),
      'labels': ?labels,
      'location': location,
      'project': ?project,
      'serviceAccount': ?serviceAccount,
      'serviceInstanceId': serviceInstanceId,
      'sparkServiceInstanceConfig': ?sparkServiceInstanceConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      gdceCluster: pulumi.decodeOptionalObjectInput(
        map['gdceCluster'],
        GdcServiceInstanceGdceCluster.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      serviceInstanceId: pulumi.decodeInput(
        map['serviceInstanceId'],
        pulumi.decodeString,
      ),
      sparkServiceInstanceConfig: pulumi.decodeOptionalInput(
        map['sparkServiceInstanceConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
