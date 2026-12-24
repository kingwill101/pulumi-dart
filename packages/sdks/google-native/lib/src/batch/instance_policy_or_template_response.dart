// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_policy_response.dart';

/// InstancePolicyOrTemplate lets you define the type of resources to use for this job either with an InstancePolicy or an instance template. If undefined, Batch picks the type of VM to use and doesn't include optional VM resources such as GPUs and extra disks.
class const InstancePolicyOrTemplateResponse({
  /// Set this field true if users want Batch to help fetch drivers from a third party location and install them for GPUs specified in policy.accelerators or instance_template on their behalf. Default is false. For Container-Optimized Image cases, Batch will install the accelerator driver following milestones of https://cloud.google.com/container-optimized-os/docs/release-notes. For non Container-Optimized Image cases, following https://github.com/GoogleCloudPlatform/compute-gpu-installation/blob/main/linux/install_gpu_driver.py.
  required final pulumi.Input<bool> installGpuDrivers,

  /// Name of an instance template used to create VMs. Named the field as 'instance_template' instead of 'template' to avoid c++ keyword conflict.
  required final pulumi.Input<String> instanceTemplate,

  /// InstancePolicy.
  required final pulumi.Input<InstancePolicyResponse> policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'installGpuDrivers': installGpuDrivers,
      'instanceTemplate': instanceTemplate,
      'policy':
          pulumi.Input.mapInputValue<
            InstancePolicyResponse,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      installGpuDrivers: pulumi.decodeInput(
        map['installGpuDrivers'],
        pulumi.decodeBool,
      ),
      instanceTemplate: pulumi.decodeInput(
        map['instanceTemplate'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeObjectInput(
        map['policy'],
        InstancePolicyResponse.fromMap,
      ),
    );
  }
}
