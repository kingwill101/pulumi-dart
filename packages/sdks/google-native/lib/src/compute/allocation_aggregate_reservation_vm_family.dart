import 'package:pulumi/pulumi.dart' as pulumi;

/// The VM family that all instances scheduled against this reservation must belong to.
enum AllocationAggregateReservationVmFamily(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  vmFamilyCloudTpuLiteDeviceCt5l("VM_FAMILY_CLOUD_TPU_LITE_DEVICE_CT5L"),
  vmFamilyCloudTpuLitePodSliceCt5lp("VM_FAMILY_CLOUD_TPU_LITE_POD_SLICE_CT5LP"),
  vmFamilyCloudTpuPodSliceCt4p("VM_FAMILY_CLOUD_TPU_POD_SLICE_CT4P");

  static AllocationAggregateReservationVmFamily fromValue(String value) =>
      switch (value) {
        "VM_FAMILY_CLOUD_TPU_LITE_DEVICE_CT5L" =>
          .vmFamilyCloudTpuLiteDeviceCt5l,
        "VM_FAMILY_CLOUD_TPU_LITE_POD_SLICE_CT5LP" =>
          .vmFamilyCloudTpuLitePodSliceCt5lp,
        "VM_FAMILY_CLOUD_TPU_POD_SLICE_CT4P" => .vmFamilyCloudTpuPodSliceCt4p,
        _ => throw ArgumentError(
          'Unknown AllocationAggregateReservationVmFamily value: $value',
        ),
      };
}
