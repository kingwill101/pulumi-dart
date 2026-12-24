// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_records_resource_record_set.dart';

/// Result data returned by getRecords.
class const GetRecordsResult({
  final String? nameRegex,

  /// The resource records sets.
  final List<GetRecordsResourceRecordSet>? resourceRecordSets,
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nameRegex': ?nameRegex,
      'resourceRecordSets': ?switch (resourceRecordSets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRecordsResourceRecordSet,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nameRegex: pulumi.decodeOptional(map['nameRegex'], pulumi.decodeString),
      resourceRecordSets: pulumi.decodeOptional(
        map['resourceRecordSets'],
        (value) =>
            pulumi.decodeObjectList(value, GetRecordsResourceRecordSet.fromMap),
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
