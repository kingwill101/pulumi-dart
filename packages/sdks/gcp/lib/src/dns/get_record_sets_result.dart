// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_record_sets_rrset.dart';

/// Result data returned by getRecordSets.
class const GetRecordSetsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? managedZone,

  /// The name of the record set.
  final String? name,
  final String? project,

  /// A list of record sets in the selected managed zone matching the filter. Structure is defined below.
  final List<GetRecordSetsRrset>? rrsets,

  /// The type of the record set.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'managedZone': ?managedZone,
      'name': ?name,
      'project': ?project,
      'rrsets': ?switch (rrsets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRecordSetsRrset, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      managedZone: pulumi.decodeOptional(
        map['managedZone'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      rrsets: pulumi.decodeOptional(
        map['rrsets'],
        (value) => pulumi.decodeObjectList(value, GetRecordSetsRrset.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
