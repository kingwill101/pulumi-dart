// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_memory_backing_memory_huge_pages_hugepage.dart';

class const DomainMemoryBackingMemoryHugePages({
  /// Defines the configuration options for huge pages, particularly their count and characteristics.
  final pulumi.Input<List<DomainMemoryBackingMemoryHugePagesHugepage>?>?
  hugepages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hugepages':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainMemoryBackingMemoryHugePagesHugepage>,
            List<Map<String, dynamic>>
          >(
            hugepages,
            (value) =>
                pulumi.Input.encodeList<
                  DomainMemoryBackingMemoryHugePagesHugepage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hugepages: pulumi.decodeOptionalInput(
        map['hugepages'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainMemoryBackingMemoryHugePagesHugepage.fromMap,
        ),
      ),
    );
  }
}
