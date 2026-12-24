// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dedicated_inference_sizes_size_disk.dart';
import 'get_dedicated_inference_sizes_size_gpus.dart';
import 'get_dedicated_inference_sizes_size_size_category.dart';

class const GetDedicatedInferenceSizesSize({
  /// The number of vCPUs.
  required final pulumi.Input<int> cpu,

  /// The currency for the price.
  required final pulumi.Input<String> currency,

  /// The disks attached to this size. Each element contains:
  required final pulumi.Input<List<GetDedicatedInferenceSizesSizeDisk>> disks,

  /// The slug identifier for this GPU size.
  required final pulumi.Input<String> gpuSlug,

  /// GPU hardware details. Each element contains:
  required final pulumi.Input<List<GetDedicatedInferenceSizesSizeGpus>> gpus,

  /// The amount of memory in MiB.
  required final pulumi.Input<int> memory,

  /// The hourly price for this GPU size.
  required final pulumi.Input<String> pricePerHour,

  /// The regions where this GPU size is available.
  required final pulumi.Input<List<String>> regions,

  /// The category this size belongs to. Each element contains:
  required final pulumi.Input<List<GetDedicatedInferenceSizesSizeSizeCategory>>
  sizeCategories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpu': cpu,
      'currency': currency,
      'disks':
          pulumi.Input.mapInputValue<
            List<GetDedicatedInferenceSizesSizeDisk>,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<
                  GetDedicatedInferenceSizesSizeDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gpuSlug': gpuSlug,
      'gpus':
          pulumi.Input.mapInputValue<
            List<GetDedicatedInferenceSizesSizeGpus>,
            List<Map<String, dynamic>>
          >(
            gpus,
            (value) =>
                pulumi.Input.encodeList<
                  GetDedicatedInferenceSizesSizeGpus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'memory': memory,
      'pricePerHour': pricePerHour,
      'regions': regions,
      'sizeCategories':
          pulumi.Input.mapInputValue<
            List<GetDedicatedInferenceSizesSizeSizeCategory>,
            List<Map<String, dynamic>>
          >(
            sizeCategories,
            (value) =>
                pulumi.Input.encodeList<
                  GetDedicatedInferenceSizesSizeSizeCategory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeInt),
      currency: pulumi.decodeInput(map['currency'], pulumi.decodeString),
      disks: pulumi.decodeInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedInferenceSizesSizeDisk.fromMap,
        ),
      ),
      gpuSlug: pulumi.decodeInput(map['gpuSlug'], pulumi.decodeString),
      gpus: pulumi.decodeInput(
        map['gpus'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedInferenceSizesSizeGpus.fromMap,
        ),
      ),
      memory: pulumi.decodeInput(map['memory'], pulumi.decodeInt),
      pricePerHour: pulumi.decodeInput(
        map['pricePerHour'],
        pulumi.decodeString,
      ),
      regions: pulumi.decodeInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sizeCategories: pulumi.decodeInput(
        map['sizeCategories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedInferenceSizesSizeSizeCategory.fromMap,
        ),
      ),
    );
  }
}
