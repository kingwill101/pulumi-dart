// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1_container_spec_response.dart';
import 'google_cloud_aiplatform_v1_disk_spec_response.dart';
import 'google_cloud_aiplatform_v1_machine_spec_response.dart';
import 'google_cloud_aiplatform_v1_nfs_mount_response.dart';
import 'google_cloud_aiplatform_v1_python_package_spec_response.dart';

/// Represents the spec of a worker pool in a job.
class const GoogleCloudAiplatformV1WorkerPoolSpecResponse({
  /// The custom container task.
  required final pulumi.Input<GoogleCloudAiplatformV1ContainerSpecResponse>
  containerSpec,

  /// Disk spec.
  required final pulumi.Input<GoogleCloudAiplatformV1DiskSpecResponse> diskSpec,

  /// Optional. Immutable. The specification of a single machine.
  required final pulumi.Input<GoogleCloudAiplatformV1MachineSpecResponse>
  machineSpec,

  /// Optional. List of NFS mount spec.
  required final pulumi.Input<List<GoogleCloudAiplatformV1NfsMountResponse>>
  nfsMounts,

  /// The Python packaged task.
  required final pulumi.Input<GoogleCloudAiplatformV1PythonPackageSpecResponse>
  pythonPackageSpec,

  /// Optional. The number of worker replicas to use for this worker pool.
  required final pulumi.Input<String> replicaCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1ContainerSpecResponse,
            Map<String, dynamic>
          >(containerSpec, (value) => value.toMap()),
      'diskSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1DiskSpecResponse,
            Map<String, dynamic>
          >(diskSpec, (value) => value.toMap()),
      'machineSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1MachineSpecResponse,
            Map<String, dynamic>
          >(machineSpec, (value) => value.toMap()),
      'nfsMounts':
          pulumi.Input.mapInputValue<
            List<GoogleCloudAiplatformV1NfsMountResponse>,
            List<Map<String, dynamic>>
          >(
            nfsMounts,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudAiplatformV1NfsMountResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pythonPackageSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1PythonPackageSpecResponse,
            Map<String, dynamic>
          >(pythonPackageSpec, (value) => value.toMap()),
      'replicaCount': replicaCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerSpec: pulumi.decodeObjectInput(
        map['containerSpec'],
        GoogleCloudAiplatformV1ContainerSpecResponse.fromMap,
      ),
      diskSpec: pulumi.decodeObjectInput(
        map['diskSpec'],
        GoogleCloudAiplatformV1DiskSpecResponse.fromMap,
      ),
      machineSpec: pulumi.decodeObjectInput(
        map['machineSpec'],
        GoogleCloudAiplatformV1MachineSpecResponse.fromMap,
      ),
      nfsMounts: pulumi.decodeInput(
        map['nfsMounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1NfsMountResponse.fromMap,
        ),
      ),
      pythonPackageSpec: pulumi.decodeObjectInput(
        map['pythonPackageSpec'],
        GoogleCloudAiplatformV1PythonPackageSpecResponse.fromMap,
      ),
      replicaCount: pulumi.decodeInput(
        map['replicaCount'],
        pulumi.decodeString,
      ),
    );
  }
}
