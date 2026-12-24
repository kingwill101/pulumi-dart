// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_custom_job_job_spec_worker_pool_spec_container_spec.dart';
import 'ai_custom_job_job_spec_worker_pool_spec_disk_spec.dart';
import 'ai_custom_job_job_spec_worker_pool_spec_lustre_mount.dart';
import 'ai_custom_job_job_spec_worker_pool_spec_machine_spec.dart';
import 'ai_custom_job_job_spec_worker_pool_spec_nfs_mount.dart';
import 'ai_custom_job_job_spec_worker_pool_spec_python_package_spec.dart';

class const AiCustomJobJobSpecWorkerPoolSpec({
  /// The custom container task. Either `containerSpec` or `pythonPackageSpec` can be provided, but not both.
  /// Structure is documented below.
  final pulumi.Input<AiCustomJobJobSpecWorkerPoolSpecContainerSpec?>?
  containerSpec,

  /// Disk spec.
  /// Structure is documented below.
  final pulumi.Input<AiCustomJobJobSpecWorkerPoolSpecDiskSpec?>? diskSpec,

  /// List of Lustre mounts.
  /// Structure is documented below.
  final pulumi.Input<List<AiCustomJobJobSpecWorkerPoolSpecLustreMount>?>?
  lustreMounts,

  /// Specification of a single machine.
  /// Structure is documented below.
  final pulumi.Input<AiCustomJobJobSpecWorkerPoolSpecMachineSpec?>? machineSpec,

  /// List of NFS mount spec.
  /// Structure is documented below.
  final pulumi.Input<List<AiCustomJobJobSpecWorkerPoolSpecNfsMount>?>?
  nfsMounts,

  /// The Python packaged task. Either `containerSpec` or `pythonPackageSpec` can be provided, but not both.
  /// Structure is documented below.
  final pulumi.Input<AiCustomJobJobSpecWorkerPoolSpecPythonPackageSpec?>?
  pythonPackageSpec,

  /// The number of worker replicas to use for this worker pool.
  final pulumi.Input<int?>? replicaCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiCustomJobJobSpecWorkerPoolSpecContainerSpec,
            Map<String, dynamic>
          >(containerSpec, (value) => value.toMap()),
      'diskSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiCustomJobJobSpecWorkerPoolSpecDiskSpec,
            Map<String, dynamic>
          >(diskSpec, (value) => value.toMap()),
      'lustreMounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiCustomJobJobSpecWorkerPoolSpecLustreMount>,
            List<Map<String, dynamic>>
          >(
            lustreMounts,
            (value) =>
                pulumi.Input.encodeList<
                  AiCustomJobJobSpecWorkerPoolSpecLustreMount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'machineSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiCustomJobJobSpecWorkerPoolSpecMachineSpec,
            Map<String, dynamic>
          >(machineSpec, (value) => value.toMap()),
      'nfsMounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiCustomJobJobSpecWorkerPoolSpecNfsMount>,
            List<Map<String, dynamic>>
          >(
            nfsMounts,
            (value) =>
                pulumi.Input.encodeList<
                  AiCustomJobJobSpecWorkerPoolSpecNfsMount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pythonPackageSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiCustomJobJobSpecWorkerPoolSpecPythonPackageSpec,
            Map<String, dynamic>
          >(pythonPackageSpec, (value) => value.toMap()),
      'replicaCount': ?replicaCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerSpec: pulumi.decodeOptionalObjectInput(
        map['containerSpec'],
        AiCustomJobJobSpecWorkerPoolSpecContainerSpec.fromMap,
      ),
      diskSpec: pulumi.decodeOptionalObjectInput(
        map['diskSpec'],
        AiCustomJobJobSpecWorkerPoolSpecDiskSpec.fromMap,
      ),
      lustreMounts: pulumi.decodeOptionalInput(
        map['lustreMounts'],
        (value) => pulumi.decodeObjectList(
          value,
          AiCustomJobJobSpecWorkerPoolSpecLustreMount.fromMap,
        ),
      ),
      machineSpec: pulumi.decodeOptionalObjectInput(
        map['machineSpec'],
        AiCustomJobJobSpecWorkerPoolSpecMachineSpec.fromMap,
      ),
      nfsMounts: pulumi.decodeOptionalInput(
        map['nfsMounts'],
        (value) => pulumi.decodeObjectList(
          value,
          AiCustomJobJobSpecWorkerPoolSpecNfsMount.fromMap,
        ),
      ),
      pythonPackageSpec: pulumi.decodeOptionalObjectInput(
        map['pythonPackageSpec'],
        AiCustomJobJobSpecWorkerPoolSpecPythonPackageSpec.fromMap,
      ),
      replicaCount: pulumi.decodeOptionalInput(
        map['replicaCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
