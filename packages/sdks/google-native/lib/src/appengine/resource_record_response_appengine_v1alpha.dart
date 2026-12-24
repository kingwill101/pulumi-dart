// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A DNS resource record.
class const ResourceRecordResponseAppengineV1alpha({
  /// Relative name of the object affected by this record. Only applicable for CNAME records. Example: 'www'.
  required final pulumi.Input<String> name,

  /// Data for this record. Values vary by record type, as defined in RFC 1035 (section 5) and RFC 1034 (section 3.6.1).
  required final pulumi.Input<String> rrdata,

  /// Resource record type. Example: AAAA.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'rrdata': rrdata, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rrdata: pulumi.decodeInput(map['rrdata'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
