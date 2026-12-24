// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_microvms_filter.dart';
import 'get_microvms_sort.dart';

/// {@template pulumi_index_get_microvms_get_microvms_args_doc}
/// Arguments for getMicrovms.
/// {@endtemplate}
/// {@macro pulumi_index_get_microvms_get_microvms_args_doc}
class const GetMicrovmsArgs({
  /// Filter the results.
  /// The `filter` block is documented below.
  final pulumi.Input<List<GetMicrovmsFilter>?>? filters,

  /// Only return MicroVMs with this exact name.
  final pulumi.Input<String?>? name,

  /// Only return MicroVMs in this region.
  final pulumi.Input<String?>? region,

  /// Sort the results.
  /// The `sort` block is documented below.
  final pulumi.Input<List<GetMicrovmsSort>?>? sorts,

  /// Only return MicroVMs that carry this tag.
  final pulumi.Input<String?>? tagName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetMicrovmsFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetMicrovmsFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': ?region,
      'sorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetMicrovmsSort>,
            List<Map<String, dynamic>>
          >(
            sorts,
            (value) =>
                pulumi.Input.encodeList<GetMicrovmsSort, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tagName': ?tagName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetMicrovmsFilter.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sorts: pulumi.decodeOptionalInput(
        map['sorts'],
        (value) => pulumi.decodeObjectList(value, GetMicrovmsSort.fromMap),
      ),
      tagName: pulumi.decodeOptionalInput(map['tagName'], pulumi.decodeString),
    );
  }
}
