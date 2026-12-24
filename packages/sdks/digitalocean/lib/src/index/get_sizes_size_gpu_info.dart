// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_sizes_size_gpu_info_vram.dart';

class const GetSizesSizeGpuInfo({
  /// The number of GPUs allocated to Droplets of this size.
  required final pulumi.Input<int> count,

  /// The model of the GPU.
  required final pulumi.Input<String> model,

  /// The GPU partition modes available for this size (e.g. `PARTITION_MODE_SPX_NPS1`, `PARTITION_MODE_DPX_NPS2`). Only returned to callers with access to the feature; an empty list means partition-mode selection is unavailable.
  required final pulumi.Input<List<String>> supportedPartitionModes,

  /// Information about the VRAM available to the GPU. The `vram` block exports `amount` (the amount of VRAM) and `unit` (the unit of measurement).
  required final pulumi.Input<List<GetSizesSizeGpuInfoVram>> vrams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': count,
      'model': model,
      'supportedPartitionModes': supportedPartitionModes,
      'vrams':
          pulumi.Input.mapInputValue<
            List<GetSizesSizeGpuInfoVram>,
            List<Map<String, dynamic>>
          >(
            vrams,
            (value) =>
                pulumi.Input.encodeList<
                  GetSizesSizeGpuInfoVram,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      model: pulumi.decodeInput(map['model'], pulumi.decodeString),
      supportedPartitionModes: pulumi.decodeInput(
        map['supportedPartitionModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vrams: pulumi.decodeInput(
        map['vrams'],
        (value) =>
            pulumi.decodeObjectList(value, GetSizesSizeGpuInfoVram.fromMap),
      ),
    );
  }
}
