// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_definition_eks_property_pod_property_container.dart';
import 'get_job_definition_eks_property_pod_property_image_pull_secret.dart';
import 'get_job_definition_eks_property_pod_property_init_container.dart';
import 'get_job_definition_eks_property_pod_property_metadata.dart';
import 'get_job_definition_eks_property_pod_property_volume.dart';

class const GetJobDefinitionEksPropertyPodProperty({
  /// Properties of the container that's used on the Amazon EKS pod. See `containers` below.
  required final pulumi.Input<
    List<GetJobDefinitionEksPropertyPodPropertyContainer>
  >
  containers,

  /// DNS policy for the pod. The default value is ClusterFirst. If the hostNetwork parameter is not specified, the default is ClusterFirstWithHostNet. ClusterFirst indicates that any DNS query that does not match the configured cluster domain suffix is forwarded to the upstream nameserver inherited from the node.
  required final pulumi.Input<String> dnsPolicy,

  /// Whether the pod uses the hosts' network IP address. The default value is true. Setting this to false enables the Kubernetes pod networking model. Most AWS Batch workloads are egress-only and don't require the overhead of IP allocation for each pod for incoming connections.
  required final pulumi.Input<bool> hostNetwork,

  /// List of Kubernetes secret resources. See `imagePullSecrets` below.
  required final pulumi.Input<
    List<GetJobDefinitionEksPropertyPodPropertyImagePullSecret>
  >
  imagePullSecrets,

  /// Containers which run before application containers, always runs to completion, and must complete successfully before the next container starts. These containers are registered with the Amazon EKS Connector agent and persists the registration information in the Kubernetes backend data store. See `initContainers` below.
  required final pulumi.Input<
    List<GetJobDefinitionEksPropertyPodPropertyInitContainer>
  >
  initContainers,

  /// Metadata about the Kubernetes pod. See `metadata` below.
  required final pulumi.Input<
    List<GetJobDefinitionEksPropertyPodPropertyMetadata>
  >
  metadatas,

  /// Name of the service account that's used to run the pod.
  required final pulumi.Input<String> serviceAccountName,

  /// Whether the processes in a container are shared, or visible, to other containers in the same pod.
  required final pulumi.Input<bool> shareProcessNamespace,

  /// List of data volumes used in a job. See `volumes` below.
  required final pulumi.Input<
    List<GetJobDefinitionEksPropertyPodPropertyVolume>
  >
  volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containers':
          pulumi.Input.mapInputValue<
            List<GetJobDefinitionEksPropertyPodPropertyContainer>,
            List<Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionEksPropertyPodPropertyContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dnsPolicy': dnsPolicy,
      'hostNetwork': hostNetwork,
      'imagePullSecrets':
          pulumi.Input.mapInputValue<
            List<GetJobDefinitionEksPropertyPodPropertyImagePullSecret>,
            List<Map<String, dynamic>>
          >(
            imagePullSecrets,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionEksPropertyPodPropertyImagePullSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'initContainers':
          pulumi.Input.mapInputValue<
            List<GetJobDefinitionEksPropertyPodPropertyInitContainer>,
            List<Map<String, dynamic>>
          >(
            initContainers,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionEksPropertyPodPropertyInitContainer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metadatas':
          pulumi.Input.mapInputValue<
            List<GetJobDefinitionEksPropertyPodPropertyMetadata>,
            List<Map<String, dynamic>>
          >(
            metadatas,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionEksPropertyPodPropertyMetadata,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceAccountName': serviceAccountName,
      'shareProcessNamespace': shareProcessNamespace,
      'volumes':
          pulumi.Input.mapInputValue<
            List<GetJobDefinitionEksPropertyPodPropertyVolume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionEksPropertyPodPropertyVolume,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containers: pulumi.decodeInput(
        map['containers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionEksPropertyPodPropertyContainer.fromMap,
        ),
      ),
      dnsPolicy: pulumi.decodeInput(map['dnsPolicy'], pulumi.decodeString),
      hostNetwork: pulumi.decodeInput(map['hostNetwork'], pulumi.decodeBool),
      imagePullSecrets: pulumi.decodeInput(
        map['imagePullSecrets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionEksPropertyPodPropertyImagePullSecret.fromMap,
        ),
      ),
      initContainers: pulumi.decodeInput(
        map['initContainers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionEksPropertyPodPropertyInitContainer.fromMap,
        ),
      ),
      metadatas: pulumi.decodeInput(
        map['metadatas'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionEksPropertyPodPropertyMetadata.fromMap,
        ),
      ),
      serviceAccountName: pulumi.decodeInput(
        map['serviceAccountName'],
        pulumi.decodeString,
      ),
      shareProcessNamespace: pulumi.decodeInput(
        map['shareProcessNamespace'],
        pulumi.decodeBool,
      ),
      volumes: pulumi.decodeInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionEksPropertyPodPropertyVolume.fromMap,
        ),
      ),
    );
  }
}
