// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_records_filter.dart';
import 'get_records_sort.dart';

/// {@template pulumi_index_get_records_get_records_args_doc}
/// Arguments for getRecords.
/// {@endtemplate}
/// {@macro pulumi_index_get_records_get_records_args_doc}
class const GetRecordsArgs({
  /// The domain name to search for DNS records
  required final pulumi.Input<String> domain,

  /// Filter the results.
  /// The `filter` block is documented below.
  final pulumi.Input<List<GetRecordsFilter>?>? filters,

  /// Sort the results.
  /// The `sort` block is documented below.
  final pulumi.Input<List<GetRecordsSort>?>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': domain,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetRecordsFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<GetRecordsFilter, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'sorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetRecordsSort>,
            List<Map<String, dynamic>>
          >(
            sorts,
            (value) =>
                pulumi.Input.encodeList<GetRecordsSort, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetRecordsFilter.fromMap),
      ),
      sorts: pulumi.decodeOptionalInput(
        map['sorts'],
        (value) => pulumi.decodeObjectList(value, GetRecordsSort.fromMap),
      ),
    );
  }
}
