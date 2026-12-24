// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'owner_reference.dart';

/// google.cloud.run.meta.v1.ObjectMeta is metadata that all persisted resources must have, which includes all objects users must create.
class const ObjectMeta({
  /// Unstructured key value map stored with a resource that may be set by external tools to store and retrieve arbitrary metadata. They are not queryable and should be preserved when modifying objects. In Cloud Run, annotations with 'run.googleapis.com/' and 'autoscaling.knative.dev' are restricted, and the accepted annotations will be different depending on the resource type. * `autoscaling.knative.dev/maxScale`: Revision. * `autoscaling.knative.dev/minScale`: Revision. * `run.googleapis.com/binary-authorization-breakglass`: Service, Job, * `run.googleapis.com/binary-authorization`: Service, Job, Execution. * `run.googleapis.com/client-name`: All resources. * `run.googleapis.com/cloudsql-instances`: Revision, Execution. * `run.googleapis.com/container-dependencies`: Revision. * `run.googleapis.com/cpu-throttling`: Revision. * `run.googleapis.com/custom-audiences`: Service. * `run.googleapis.com/description`: Service. * `run.googleapis.com/disable-default-url`: Service. * `run.googleapis.com/encryption-key-shutdown-hours`: Revision * `run.googleapis.com/encryption-key`: Revision, Execution. * `run.googleapis.com/execution-environment`: Revision, Execution. * `run.googleapis.com/gc-traffic-tags`: Service. * `run.googleapis.com/ingress`: Service. * `run.googleapis.com/launch-stage`: Service, Job. * `run.googleapis.com/minScale`: Service (ALPHA) * `run.googleapis.com/network-interfaces`: Revision, Execution. * `run.googleapis.com/post-key-revocation-action-type`: Revision. * `run.googleapis.com/secrets`: Revision, Execution. * `run.googleapis.com/secure-session-agent`: Revision. * `run.googleapis.com/sessionAffinity`: Revision. * `run.googleapis.com/startup-cpu-boost`: Revision. * `run.googleapis.com/vpc-access-connector`: Revision, Execution. * `run.googleapis.com/vpc-access-egress`: Revision, Execution.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Not supported by Cloud Run
  final pulumi.Input<String?>? clusterName,

  /// UTC timestamp representing the server time when this object was created.
  final pulumi.Input<String?>? creationTimestamp,

  /// Not supported by Cloud Run
  final pulumi.Input<int?>? deletionGracePeriodSeconds,

  /// The read-only soft deletion timestamp for this resource. In Cloud Run, users are not able to set this field. Instead, they must call the corresponding Delete API.
  final pulumi.Input<String?>? deletionTimestamp,

  /// Not supported by Cloud Run
  final pulumi.Input<List<String>?>? finalizers,

  /// Not supported by Cloud Run
  final pulumi.Input<String?>? generateName,

  /// A system-provided sequence number representing a specific generation of the desired state.
  final pulumi.Input<int?>? generation,

  /// Map of string keys and values that can be used to organize and categorize (scope and select) objects. May match selectors of replication controllers and routes.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The name of the resource. Name is required when creating top-level resources (Service, Job), must be unique within a Cloud Run project/region, and cannot be changed once created.
  required final pulumi.Input<String> name,

  /// Defines the space within each name must be unique within a Cloud Run region. In Cloud Run, it must be project ID or number.
  required final pulumi.Input<String> namespace,

  /// Not supported by Cloud Run
  final pulumi.Input<List<OwnerReference>?>? ownerReferences,

  /// Opaque, system-generated value that represents the internal version of this object that can be used by clients to determine when objects have changed. May be used for optimistic concurrency, change detection, and the watch operation on a resource or set of resources. Clients must treat these values as opaque and passed unmodified back to the server or omit the value to disable conflict-detection.
  final pulumi.Input<String?>? resourceVersion,

  /// URL representing this object.
  final pulumi.Input<String?>? selfLink,

  /// Unique, system-generated identifier for this resource.
  final pulumi.Input<String?>? uid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'clusterName': ?clusterName,
      'creationTimestamp': ?creationTimestamp,
      'deletionGracePeriodSeconds': ?deletionGracePeriodSeconds,
      'deletionTimestamp': ?deletionTimestamp,
      'finalizers': ?finalizers,
      'generateName': ?generateName,
      'generation': ?generation,
      'labels': ?labels,
      'name': name,
      'namespace': namespace,
      'ownerReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<OwnerReference>,
            List<Map<String, dynamic>>
          >(
            ownerReferences,
            (value) =>
                pulumi.Input.encodeList<OwnerReference, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'resourceVersion': ?resourceVersion,
      'selfLink': ?selfLink,
      'uid': ?uid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      creationTimestamp: pulumi.decodeOptionalInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deletionGracePeriodSeconds: pulumi.decodeOptionalInput(
        map['deletionGracePeriodSeconds'],
        pulumi.decodeInt,
      ),
      deletionTimestamp: pulumi.decodeOptionalInput(
        map['deletionTimestamp'],
        pulumi.decodeString,
      ),
      finalizers: pulumi.decodeOptionalInput(
        map['finalizers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      generateName: pulumi.decodeOptionalInput(
        map['generateName'],
        pulumi.decodeString,
      ),
      generation: pulumi.decodeOptionalInput(
        map['generation'],
        pulumi.decodeInt,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      ownerReferences: pulumi.decodeOptionalInput(
        map['ownerReferences'],
        (value) => pulumi.decodeObjectList(value, OwnerReference.fromMap),
      ),
      resourceVersion: pulumi.decodeOptionalInput(
        map['resourceVersion'],
        pulumi.decodeString,
      ),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
    );
  }
}
