// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gdc_service_instance_gdce_cluster.dart';

/// Input properties used for looking up and filtering GdcServiceInstance resources.
class const GdcServiceInstanceState({
  /// The timestamp when the resource was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// User-provided human-readable name to be used in user interfaces.
  final pulumi.Input<String?>? displayName,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Effective service account associated with ServiceInstance. This will be the serviceAccount if specified. Otherwise, it will be an automatically created per-resource P4SA that also automatically has Fleet Workload. Identity bindings applied.
  final pulumi.Input<String?>? effectiveServiceAccount,

  /// Gdce cluster information.
  /// Structure is documented below.
  final pulumi.Input<GdcServiceInstanceGdceCluster?>? gdceCluster,

  /// The labels to associate with this service instance. Labels may be used for filtering and billing tracking.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Location of the resource.
  final pulumi.Input<String?>? location,

  /// Identifier. The name of the service instance.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Whether the service instance is currently reconciling. True if the current state of the resource does not match the intended state, and the system is working to reconcile them, whether or not the change was user initiated.
  final pulumi.Input<bool?>? reconciling,

  /// The intended state to which the service instance is reconciling. Possible values:
  /// * `CREATING`
  /// * `ACTIVE`
  /// * `DISCONNECTED`
  /// * `DELETING`
  /// * `STOPPING`
  /// * `STOPPED`
  /// * `STARTING`
  /// * `UPDATING`
  /// * `FAILED`
  final pulumi.Input<String?>? requestedState,

  /// Requested service account to associate with ServiceInstance.
  final pulumi.Input<String?>? serviceAccount,

  /// Id of the service instance.
  final pulumi.Input<String?>? serviceInstanceId,

  /// Spark-specific service instance configuration.
  final pulumi.Input<Map<String, dynamic>?>? sparkServiceInstanceConfig,

  /// The current state. Possible values:
  /// * `CREATING`
  /// * `ACTIVE`
  /// * `DISCONNECTED`
  /// * `DELETING`
  /// * `STOPPING`
  /// * `STOPPED`
  /// * `STARTING`
  /// * `UPDATING`
  /// * `FAILED`
  final pulumi.Input<String?>? state,

  /// A message explaining the current state.
  final pulumi.Input<String?>? stateMessage,

  /// System generated unique identifier for this service instance, formatted as UUID4.
  final pulumi.Input<String?>? uid,

  /// The timestamp when the resource was most recently updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'effectiveLabels': ?effectiveLabels,
      'effectiveServiceAccount': ?effectiveServiceAccount,
      'gdceCluster':
          ?pulumi.Input.mapOptionalInputValue<
            GdcServiceInstanceGdceCluster,
            Map<String, dynamic>
          >(gdceCluster, (value) => value.toMap()),
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'reconciling': ?reconciling,
      'requestedState': ?requestedState,
      'serviceAccount': ?serviceAccount,
      'serviceInstanceId': ?serviceInstanceId,
      'sparkServiceInstanceConfig': ?sparkServiceInstanceConfig,
      'state': ?state,
      'stateMessage': ?stateMessage,
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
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
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      effectiveServiceAccount: pulumi.decodeOptionalInput(
        map['effectiveServiceAccount'],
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
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      reconciling: pulumi.decodeOptionalInput(
        map['reconciling'],
        pulumi.decodeBool,
      ),
      requestedState: pulumi.decodeOptionalInput(
        map['requestedState'],
        pulumi.decodeString,
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      serviceInstanceId: pulumi.decodeOptionalInput(
        map['serviceInstanceId'],
        pulumi.decodeString,
      ),
      sparkServiceInstanceConfig: pulumi.decodeOptionalInput(
        map['sparkServiceInstanceConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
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
    );
  }
}
