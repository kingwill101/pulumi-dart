import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the disk backing type.
enum DiskType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFlat("flat"),
  valuePmem("pmem"),
  valueRawphysical("rawphysical"),
  valueRawvirtual("rawvirtual"),
  valueSparse("sparse"),
  valueSesparse("sesparse"),
  valueUnknown("unknown");

  static DiskType fromValue(String value) => switch (value) {
    "flat" => .valueFlat,
    "pmem" => .valuePmem,
    "rawphysical" => .valueRawphysical,
    "rawvirtual" => .valueRawvirtual,
    "sparse" => .valueSparse,
    "sesparse" => .valueSesparse,
    "unknown" => .valueUnknown,
    _ => throw ArgumentError('Unknown DiskType value: $value'),
  };
}
