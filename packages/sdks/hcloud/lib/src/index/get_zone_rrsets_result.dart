// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zone_rrsets_rrset.dart';

/// Result data returned by getZoneRrsets.
class const GetZoneRrsetsResult({
  /// The ID of this resource.
  final String? id,
  final List<GetZoneRrsetsRrset>? rrsets,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector)
  final String? withSelector,

  /// ID or Name of the parent Zone.
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'rrsets': ?switch (rrsets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetZoneRrsetsRrset, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'withSelector': ?withSelector,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      rrsets: pulumi.decodeOptional(
        map['rrsets'],
        (value) => pulumi.decodeObjectList(value, GetZoneRrsetsRrset.fromMap),
      ),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
