// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_container_spec.dart';
import 'google_cloud_aiplatform_v1beta1_disk_spec.dart';
import 'google_cloud_aiplatform_v1beta1_machine_spec.dart';
import 'google_cloud_aiplatform_v1beta1_nfs_mount.dart';
import 'google_cloud_aiplatform_v1beta1_python_package_spec.dart';

/// Represents the spec of a worker pool in a job.
class const GoogleCloudAiplatformV1beta1WorkerPoolSpec({
  /// The custom container task.
  final pulumi.Input<GoogleCloudAiplatformV1beta1ContainerSpec?>? containerSpec,

  /// Disk spec.
  final pulumi.Input<GoogleCloudAiplatformV1beta1DiskSpec?>? diskSpec,

  /// Optional. Immutable. The specification of a single machine.
  final pulumi.Input<GoogleCloudAiplatformV1beta1MachineSpec?>? machineSpec,

  /// Optional. List of NFS mount spec.
  final pulumi.Input<List<GoogleCloudAiplatformV1beta1NfsMount>?>? nfsMounts,

  /// The Python packaged task.
  final pulumi.Input<GoogleCloudAiplatformV1beta1PythonPackageSpec?>?
  pythonPackageSpec,

  /// Optional. The number of worker replicas to use for this worker pool.
  final pulumi.Input<String?>? replicaCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1ContainerSpec,
            Map<String, dynamic>
          >(containerSpec, (value) => value.toMap()),
      'diskSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1DiskSpec,
            Map<String, dynamic>
          >(diskSpec, (value) => value.toMap()),
      'machineSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1MachineSpec,
            Map<String, dynamic>
          >(machineSpec, (value) => value.toMap()),
      'nfsMounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudAiplatformV1beta1NfsMount>,
            List<Map<String, dynamic>>
          >(
            nfsMounts,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudAiplatformV1beta1NfsMount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pythonPackageSpec':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudAiplatformV1beta1PythonPackageSpec,
            Map<String, dynamic>
          >(pythonPackageSpec, (value) => value.toMap()),
      'replicaCount': ?replicaCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerSpec: pulumi.decodeOptionalObjectInput(
        map['containerSpec'],
        GoogleCloudAiplatformV1beta1ContainerSpec.fromMap,
      ),
      diskSpec: pulumi.decodeOptionalObjectInput(
        map['diskSpec'],
        GoogleCloudAiplatformV1beta1DiskSpec.fromMap,
      ),
      machineSpec: pulumi.decodeOptionalObjectInput(
        map['machineSpec'],
        GoogleCloudAiplatformV1beta1MachineSpec.fromMap,
      ),
      nfsMounts: pulumi.decodeOptionalInput(
        map['nfsMounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1NfsMount.fromMap,
        ),
      ),
      pythonPackageSpec: pulumi.decodeOptionalObjectInput(
        map['pythonPackageSpec'],
        GoogleCloudAiplatformV1beta1PythonPackageSpec.fromMap,
      ),
      replicaCount: pulumi.decodeOptionalInput(
        map['replicaCount'],
        pulumi.decodeString,
      ),
    );
  }
}
