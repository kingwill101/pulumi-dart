// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_record_type.dart';

/// A DNS resource record.
class const ResourceRecord({
  /// Relative name of the object affected by this record. Only applicable for `CNAME` records. Example: 'www'.
  final pulumi.Input<String?>? name,

  /// Data for this record. Values vary by record type, as defined in RFC 1035 (section 5) and RFC 1034 (section 3.6.1).
  final pulumi.Input<String?>? rrdata,

  /// Resource record type. Example: `AAAA`.
  final pulumi.Input<ResourceRecordType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'rrdata': ?rrdata,
      'type': ?pulumi.Input.mapOptionalInputValue<ResourceRecordType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rrdata: pulumi.decodeOptionalInput(map['rrdata'], pulumi.decodeString),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        ResourceRecordType.fromValue,
      ),
    );
  }
}
