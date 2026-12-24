// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_sizes_size_gpu_info.dart';

class const GetSizesSize({
  /// This represents whether new Droplets can be created with this size.
  required final pulumi.Input<bool> available,

  /// The amount of disk space set aside for Droplets of this size. The value is measured in gigabytes.
  required final pulumi.Input<int> disk,

  /// Information about the GPU available to Droplets created with this size. Only present on GPU sizes. The `gpuInfo` block is documented below.
  required final pulumi.Input<List<GetSizesSizeGpuInfo>> gpuInfos,

  /// The amount of RAM allocated to Droplets created of this size. The value is measured in megabytes.
  required final pulumi.Input<int> memory,

  /// The hourly cost of Droplets created in this size as measured hourly. The value is measured in US dollars.
  required final pulumi.Input<double> priceHourly,

  /// The monthly cost of Droplets created in this size if they are kept for an entire month. The value is measured in US dollars.
  required final pulumi.Input<double> priceMonthly,

  /// List of region slugs where Droplets can be created in this size.
  required final pulumi.Input<List<String>> regions,

  /// A human-readable string that is used to uniquely identify each size.
  required final pulumi.Input<String> slug,

  /// The amount of transfer bandwidth that is available for Droplets created in this size. This only counts traffic on the public interface. The value is given in terabytes.
  required final pulumi.Input<double> transfer,

  /// The number of CPUs allocated to Droplets of this size.
  required final pulumi.Input<int> vcpus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'available': available,
      'disk': disk,
      'gpuInfos':
          pulumi.Input.mapInputValue<
            List<GetSizesSizeGpuInfo>,
            List<Map<String, dynamic>>
          >(
            gpuInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetSizesSizeGpuInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'memory': memory,
      'priceHourly': priceHourly,
      'priceMonthly': priceMonthly,
      'regions': regions,
      'slug': slug,
      'transfer': transfer,
      'vcpus': vcpus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      available: pulumi.decodeInput(map['available'], pulumi.decodeBool),
      disk: pulumi.decodeInput(map['disk'], pulumi.decodeInt),
      gpuInfos: pulumi.decodeInput(
        map['gpuInfos'],
        (value) => pulumi.decodeObjectList(value, GetSizesSizeGpuInfo.fromMap),
      ),
      memory: pulumi.decodeInput(map['memory'], pulumi.decodeInt),
      priceHourly: pulumi.decodeInput(map['priceHourly'], pulumi.decodeNumber),
      priceMonthly: pulumi.decodeInput(
        map['priceMonthly'],
        pulumi.decodeNumber,
      ),
      regions: pulumi.decodeInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      slug: pulumi.decodeInput(map['slug'], pulumi.decodeString),
      transfer: pulumi.decodeInput(map['transfer'], pulumi.decodeNumber),
      vcpus: pulumi.decodeInput(map['vcpus'], pulumi.decodeInt),
    );
  }
}
