// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_droplets_droplet.dart';
import 'get_droplets_filter.dart';
import 'get_droplets_sort.dart';

/// Result data returned by getDroplets.
class const GetDropletsResult({
  /// A list of Droplets satisfying any `filter` and `sort` criteria. Each Droplet has the following attributes:
  final List<GetDropletsDroplet>? droplets,
  final List<GetDropletsFilter>? filters,
  final bool? gpus,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetDropletsSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'droplets': ?switch (droplets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDropletsDroplet, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDropletsFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'gpus': ?gpus,
      'id': ?id,
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDropletsSort, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      droplets: pulumi.decodeOptional(
        map['droplets'],
        (value) => pulumi.decodeObjectList(value, GetDropletsDroplet.fromMap),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetDropletsFilter.fromMap),
      ),
      gpus: pulumi.decodeOptional(map['gpus'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) => pulumi.decodeObjectList(value, GetDropletsSort.fromMap),
      ),
    );
  }
}
