// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_cpu_numa_cell_distances_sibling.dart';

class const DomainCpuNumaCellDistances({
  /// Describes the sibling CPUs within the NUMA cell, defining distance metrics for optimized access.
  final pulumi.Input<List<DomainCpuNumaCellDistancesSibling>?>? siblings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'siblings':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainCpuNumaCellDistancesSibling>,
            List<Map<String, dynamic>>
          >(
            siblings,
            (value) =>
                pulumi.Input.encodeList<
                  DomainCpuNumaCellDistancesSibling,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      siblings: pulumi.decodeOptionalInput(
        map['siblings'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainCpuNumaCellDistancesSibling.fromMap,
        ),
      ),
    );
  }
}
