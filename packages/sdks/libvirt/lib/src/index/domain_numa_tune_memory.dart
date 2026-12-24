// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainNumaTuneMemory({
  /// Sets the allocation mode for NUMA memory, influencing how memory is distributed across nodes.
  final pulumi.Input<String?>? mode,

  /// Specifies the nodeset for memory allocation for the NUMA settings, allowing for tailored memory configurations.
  final pulumi.Input<String?>? nodeset,

  /// Defines the placement strategy for NUMA memory, orienting memory allocation toward specific nodes.
  final pulumi.Input<String?>? placement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'nodeset': ?nodeset,
      'placement': ?placement,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      nodeset: pulumi.decodeOptionalInput(map['nodeset'], pulumi.decodeString),
      placement: pulumi.decodeOptionalInput(
        map['placement'],
        pulumi.decodeString,
      ),
    );
  }
}
