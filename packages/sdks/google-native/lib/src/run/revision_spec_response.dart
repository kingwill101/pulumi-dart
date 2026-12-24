// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_response.dart';
import 'local_object_reference_response.dart';
import 'volume_response.dart';

/// RevisionSpec holds the desired state of the Revision (from the client).
class const RevisionSpecResponse({
  /// ContainerConcurrency specifies the maximum allowed in-flight (concurrent) requests per container instance of the Revision. If not specified, defaults to 80.
  required final pulumi.Input<int> containerConcurrency,

  /// Containers holds the single container that defines the unit of execution for this Revision. In the context of a Revision, we disallow a number of fields on this Container, including: name and lifecycle. In Cloud Run, only a single container may be provided.
  required final pulumi.Input<List<ContainerResponse>> containers,

  /// Not supported by Cloud Run.
  required final pulumi.Input<bool> enableServiceLinks,

  /// Not supported by Cloud Run.
  required final pulumi.Input<List<LocalObjectReferenceResponse>>
  imagePullSecrets,

  /// Email address of the IAM service account associated with the revision of the service. The service account represents the identity of the running revision, and determines what permissions the revision has. If not provided, the revision will use the project's default service account.
  required final pulumi.Input<String> serviceAccountName,

  /// TimeoutSeconds holds the max duration the instance is allowed for responding to a request. Cloud Run: defaults to 300 seconds (5 minutes). Maximum allowed value is 3600 seconds (1 hour).
  required final pulumi.Input<int> timeoutSeconds,
  required final pulumi.Input<List<VolumeResponse>> volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerConcurrency': containerConcurrency,
      'containers':
          pulumi.Input.mapInputValue<
            List<ContainerResponse>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableServiceLinks': enableServiceLinks,
      'imagePullSecrets':
          pulumi.Input.mapInputValue<
            List<LocalObjectReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            imagePullSecrets,
            (value) =>
                pulumi.Input.encodeList<
                  LocalObjectReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceAccountName': serviceAccountName,
      'timeoutSeconds': timeoutSeconds,
      'volumes':
          pulumi.Input.mapInputValue<
            List<VolumeResponse>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<VolumeResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerConcurrency: pulumi.decodeInput(
        map['containerConcurrency'],
        pulumi.decodeInt,
      ),
      containers: pulumi.decodeInput(
        map['containers'],
        (value) => pulumi.decodeObjectList(value, ContainerResponse.fromMap),
      ),
      enableServiceLinks: pulumi.decodeInput(
        map['enableServiceLinks'],
        pulumi.decodeBool,
      ),
      imagePullSecrets: pulumi.decodeInput(
        map['imagePullSecrets'],
        (value) => pulumi.decodeObjectList(
          value,
          LocalObjectReferenceResponse.fromMap,
        ),
      ),
      serviceAccountName: pulumi.decodeInput(
        map['serviceAccountName'],
        pulumi.decodeString,
      ),
      timeoutSeconds: pulumi.decodeInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
      volumes: pulumi.decodeInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(value, VolumeResponse.fromMap),
      ),
    );
  }
}
