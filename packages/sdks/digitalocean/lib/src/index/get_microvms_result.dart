// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_microvms_filter.dart';
import 'get_microvms_micro_vm.dart';
import 'get_microvms_sort.dart';

/// Result data returned by getMicrovms.
class const GetMicrovmsResult({
  final List<GetMicrovmsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of MicroVMs satisfying any `filter` and `sort` criteria.
  /// Each MicroVM has the same attributes as the
  /// `digitalocean.Microvm` data source.
  final List<GetMicrovmsMicroVm>? microVms,
  final String? name,
  final String? region,
  final List<GetMicrovmsSort>? sorts,
  final String? tagName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetMicrovmsFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'microVms': ?switch (microVms) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetMicrovmsMicroVm, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
      'region': ?region,
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetMicrovmsSort, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tagName': ?tagName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetMicrovmsFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      microVms: pulumi.decodeOptional(
        map['microVms'],
        (value) => pulumi.decodeObjectList(value, GetMicrovmsMicroVm.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) => pulumi.decodeObjectList(value, GetMicrovmsSort.fromMap),
      ),
      tagName: pulumi.decodeOptional(map['tagName'], pulumi.decodeString),
    );
  }
}
