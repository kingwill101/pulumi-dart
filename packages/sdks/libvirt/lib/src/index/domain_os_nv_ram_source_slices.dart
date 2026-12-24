// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_os_nv_ram_source_slices_slice.dart';

class const DomainOsNvRamSourceSlices({
  /// Specifies individual slice configurations within the mirror source.
  final pulumi.Input<List<DomainOsNvRamSourceSlicesSlice>?>? slices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'slices':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainOsNvRamSourceSlicesSlice>,
            List<Map<String, dynamic>>
          >(
            slices,
            (value) =>
                pulumi.Input.encodeList<
                  DomainOsNvRamSourceSlicesSlice,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      slices: pulumi.decodeOptionalInput(
        map['slices'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainOsNvRamSourceSlicesSlice.fromMap,
        ),
      ),
    );
  }
}
