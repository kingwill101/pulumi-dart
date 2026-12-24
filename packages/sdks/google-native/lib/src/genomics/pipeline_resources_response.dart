// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_response.dart';

/// The system resources for the pipeline run.
class const PipelineResourcesResponse({
  /// Optional. The number of accelerators of the specified type to attach. By specifying this parameter, you will download and install the following third-party software onto your managed Compute Engine instances: NVIDIA® Tesla® drivers and NVIDIA® CUDA toolkit.
  required final pulumi.Input<String> acceleratorCount,

  /// Optional. The Compute Engine defined accelerator type. By specifying this parameter, you will download and install the following third-party software onto your managed Compute Engine instances: NVIDIA® Tesla® drivers and NVIDIA® CUDA toolkit. Please see https://cloud.google.com/compute/docs/gpus/ for a list of available accelerator types.
  required final pulumi.Input<String> acceleratorType,

  /// The size of the boot disk. Defaults to 10 (GB).
  required final pulumi.Input<int> bootDiskSizeGb,

  /// Disks to attach.
  required final pulumi.Input<List<DiskResponse>> disks,

  /// The minimum number of cores to use. Defaults to 1.
  required final pulumi.Input<int> minimumCpuCores,

  /// The minimum amount of RAM to use. Defaults to 3.75 (GB)
  required final pulumi.Input<double> minimumRamGb,

  /// Whether to assign an external IP to the instance. This is an experimental feature that may go away. Defaults to false. Corresponds to `--no_address` flag for [gcloud compute instances create] (https://cloud.google.com/sdk/gcloud/reference/compute/instances/create). In order to use this, must be true for both create time and run time. Cannot be true at run time if false at create time. If you need to ssh into a private IP VM for debugging, you can ssh to a public VM and then ssh into the private VM's Internal IP. If noAddress is set, this pipeline run may only load docker images from Google Container Registry and not Docker Hub. Before using this, you must [configure access to Google services from internal IPs](https://cloud.google.com/compute/docs/configure-private-google-access#configuring_access_to_google_services_from_internal_ips).
  required final pulumi.Input<bool> noAddress,

  /// Whether to use preemptible VMs. Defaults to `false`. In order to use this, must be true for both create time and run time. Cannot be true at run time if false at create time.
  required final pulumi.Input<bool> preemptible,

  /// List of Google Compute Engine availability zones to which resource creation will restricted. If empty, any zone may be chosen.
  required final pulumi.Input<List<String>> zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorCount': acceleratorCount,
      'acceleratorType': acceleratorType,
      'bootDiskSizeGb': bootDiskSizeGb,
      'disks':
          pulumi.Input.mapInputValue<
            List<DiskResponse>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<DiskResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'minimumCpuCores': minimumCpuCores,
      'minimumRamGb': minimumRamGb,
      'noAddress': noAddress,
      'preemptible': preemptible,
      'zones': zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorCount: pulumi.decodeInput(
        map['acceleratorCount'],
        pulumi.decodeString,
      ),
      acceleratorType: pulumi.decodeInput(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
      bootDiskSizeGb: pulumi.decodeInput(
        map['bootDiskSizeGb'],
        pulumi.decodeInt,
      ),
      disks: pulumi.decodeInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(value, DiskResponse.fromMap),
      ),
      minimumCpuCores: pulumi.decodeInput(
        map['minimumCpuCores'],
        pulumi.decodeInt,
      ),
      minimumRamGb: pulumi.decodeInput(
        map['minimumRamGb'],
        pulumi.decodeNumber,
      ),
      noAddress: pulumi.decodeInput(map['noAddress'], pulumi.decodeBool),
      preemptible: pulumi.decodeInput(map['preemptible'], pulumi.decodeBool),
      zones: pulumi.decodeInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
