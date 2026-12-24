// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainMemoryBackingMemoryHugePagesHugepage({
  /// Specifies the NUMA nodeset where huge pages can be allocated, controlling memory locality.
  final pulumi.Input<String?>? nodeset,

  /// Sets the size of each huge page, which impacts memory management and performance.
  required final pulumi.Input<double> size,

  /// Indicates the unit for the huge page size, specifying the measurement of the size configuration.
  final pulumi.Input<String?>? unit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nodeset': ?nodeset, 'size': size, 'unit': ?unit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeset: pulumi.decodeOptionalInput(map['nodeset'], pulumi.decodeString),
      size: pulumi.decodeInput(map['size'], pulumi.decodeNumber),
      unit: pulumi.decodeOptionalInput(map['unit'], pulumi.decodeString),
    );
  }
}
