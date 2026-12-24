// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_records_filter.dart';
import 'get_records_record.dart';
import 'get_records_sort.dart';

/// Result data returned by getRecords.
class const GetRecordsResult({
  /// Domain of the DNS record.
  final String? domain,
  final List<GetRecordsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetRecordsRecord>? records,
  final List<GetRecordsSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': ?domain,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRecordsFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'records': ?switch (records) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRecordsRecord, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRecordsSort, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetRecordsFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      records: pulumi.decodeOptional(
        map['records'],
        (value) => pulumi.decodeObjectList(value, GetRecordsRecord.fromMap),
      ),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) => pulumi.decodeObjectList(value, GetRecordsSort.fromMap),
      ),
    );
  }
}
