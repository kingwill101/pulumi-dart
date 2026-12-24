// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_container.dart';
import 'instance_sandboxes.dart';
import 'instance_volume.dart';

/// {@template pulumi_cloudrunv2_instance_instance_args_doc}
/// The set of arguments for Instance.
/// {@endtemplate}
/// {@macro pulumi_cloudrunv2_instance_instance_args_doc}
class const InstanceArgs({
  /// Unstructured key value map that may be set by external tools to store and arbitrary metadata. They are not queryable and should be preserved when modifying objects.
  /// Cloud Run API v2 does not support annotations with `run.googleapis.com`, `cloud.googleapis.com`, `serving.knative.dev`, or `autoscaling.knative.dev` namespaces, and they will be rejected in new resources.
  /// This field follows Kubernetes annotations' namespacing, limits, and rules.
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Arbitrary identifier for the API client.
  final pulumi.Input<String?>? client,

  /// Arbitrary version identifier for the API client.
  final pulumi.Input<String?>? clientVersion,

  /// Holds the single container that defines the unit of execution for this Instance.
  /// Structure is documented below.
  required final pulumi.Input<List<InstanceContainer>> containers,

  /// Disables public resolution of the default URI of this Instance.
  final pulumi.Input<bool?>? defaultUriDisabled,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A reference to a customer managed encryption key (CMEK) to use to encrypt this container image. For more information, go to https://cloud.google.com/run/docs/securing/using-cmek
  final pulumi.Input<String?>? encryptionKey,

  /// The action to take if the encryption key is revoked.
  /// Possible values are: `PREVENT_NEW`, `SHUTDOWN`.
  final pulumi.Input<String?>? encryptionKeyRevocationAction,

  /// If encryptionKeyRevocationAction is SHUTDOWN, the duration before shutting down all instances. The minimum increment is 1 hour.
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s".
  final pulumi.Input<String?>? encryptionKeyShutdownDuration,

  /// Provides the ingress settings for this Instance. On output, returns the currently observed ingress settings, or INGRESS_TRAFFIC_UNSPECIFIED if no revision is active.
  /// Possible values are: `INGRESS_TRAFFIC_ALL`, `INGRESS_TRAFFIC_INTERNAL_ONLY`, `INGRESS_TRAFFIC_INTERNAL_LOAD_BALANCER`.
  final pulumi.Input<String?>? ingress,

  /// Disables IAM permission check for run.routes.invoke for callers of this Instance. For more information, visit https://cloud.google.com/run/docs/securing/managing-access#invoker_check.
  final pulumi.Input<bool?>? invokerIamDisabled,

  /// Unstructured key value map that can be used to organize and categorize objects. User-provided labels are shared with Google's billing system, so they can be used to filter, or break down billing charges by team, component,
  /// environment, state, etc. For more information, visit https://docs.cloud.google.com/resource-manager/docs/creating-managing-labels or https://cloud.google.com/run/docs/configuring/labels.
  /// Cloud Run API v2 does not support labels with `run.googleapis.com`, `cloud.googleapis.com`, `serving.knative.dev`, or `autoscaling.knative.dev` namespaces, and they will be rejected.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The launch stage as defined by [Google Cloud Platform Launch Stages](https://cloud.google.com/products#product-launch-stages). Cloud Run supports ALPHA, BETA, and GA. If no value is specified, GA is assumed. Set the launch stage to a preview stage on input to allow use of preview features in that stage. On read (or output), describes whether the resource uses preview features.
  /// For example, if ALPHA is provided as input, but only BETA and GA-level features are used, this field will be BETA on output.
  /// Possible values are: `UNIMPLEMENTED`, `PRELAUNCH`, `EARLY_ACCESS`, `ALPHA`, `BETA`, `GA`, `DEPRECATED`.
  final pulumi.Input<String?>? launchStage,

  /// The location of the cloud run instance
  required final pulumi.Input<String> location,

  /// Name of the Instance.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Restart policy for the Instance. If not provided, the default is ON_FAILURE.
  /// Possible values are: `ALWAYS`, `ON_FAILURE`, `NEVER`.
  final pulumi.Input<String?>? restartPolicy,

  /// Configuration for sandboxes.
  /// Structure is documented below.
  final pulumi.Input<InstanceSandboxes?>? sandboxes,

  /// Email address of the IAM service account associated with the Instance. The service account represents the identity of the running Instance, and determines what permissions the instance has.
  final pulumi.Input<String?>? serviceAccount,

  /// A list of Volumes to make available to containers.
  /// Structure is documented below.
  final pulumi.Input<List<InstanceVolume>?>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'client': ?client,
      'clientVersion': ?clientVersion,
      'containers':
          pulumi.Input.mapInputValue<
            List<InstanceContainer>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  InstanceContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultUriDisabled': ?defaultUriDisabled,
      'deletionPolicy': ?deletionPolicy,
      'encryptionKey': ?encryptionKey,
      'encryptionKeyRevocationAction': ?encryptionKeyRevocationAction,
      'encryptionKeyShutdownDuration': ?encryptionKeyShutdownDuration,
      'ingress': ?ingress,
      'invokerIamDisabled': ?invokerIamDisabled,
      'labels': ?labels,
      'launchStage': ?launchStage,
      'location': location,
      'name': ?name,
      'project': ?project,
      'restartPolicy': ?restartPolicy,
      'sandboxes':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceSandboxes,
            Map<String, dynamic>
          >(sandboxes, (value) => value.toMap()),
      'serviceAccount': ?serviceAccount,
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstanceVolume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<InstanceVolume, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      client: pulumi.decodeOptionalInput(map['client'], pulumi.decodeString),
      clientVersion: pulumi.decodeOptionalInput(
        map['clientVersion'],
        pulumi.decodeString,
      ),
      containers: pulumi.decodeInput(
        map['containers'],
        (value) => pulumi.decodeObjectList(value, InstanceContainer.fromMap),
      ),
      defaultUriDisabled: pulumi.decodeOptionalInput(
        map['defaultUriDisabled'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      encryptionKey: pulumi.decodeOptionalInput(
        map['encryptionKey'],
        pulumi.decodeString,
      ),
      encryptionKeyRevocationAction: pulumi.decodeOptionalInput(
        map['encryptionKeyRevocationAction'],
        pulumi.decodeString,
      ),
      encryptionKeyShutdownDuration: pulumi.decodeOptionalInput(
        map['encryptionKeyShutdownDuration'],
        pulumi.decodeString,
      ),
      ingress: pulumi.decodeOptionalInput(map['ingress'], pulumi.decodeString),
      invokerIamDisabled: pulumi.decodeOptionalInput(
        map['invokerIamDisabled'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      launchStage: pulumi.decodeOptionalInput(
        map['launchStage'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      restartPolicy: pulumi.decodeOptionalInput(
        map['restartPolicy'],
        pulumi.decodeString,
      ),
      sandboxes: pulumi.decodeOptionalObjectInput(
        map['sandboxes'],
        InstanceSandboxes.fromMap,
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(value, InstanceVolume.fromMap),
      ),
    );
  }
}
