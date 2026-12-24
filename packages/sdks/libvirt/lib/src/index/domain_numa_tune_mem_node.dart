// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainNumaTuneMemNode({
  /// Sets the cell ID for the NUMA nodes, identifying the specific physical memory locality.
  required final pulumi.Input<double> cellId,

  /// Defines the allocation mode for memory on NUMA nodes, which can optimize performance based on architecture.
  required final pulumi.Input<String> mode,

  /// Specifies the nodeset for memory allocation within the NUMA architecture, impacting memory distribution.
  required final pulumi.Input<String> nodeset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cellId': cellId,
      'mode': mode,
      'nodeset': nodeset,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cellId: pulumi.decodeInput(map['cellId'], pulumi.decodeNumber),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      nodeset: pulumi.decodeInput(map['nodeset'], pulumi.decodeString),
    );
  }
}
