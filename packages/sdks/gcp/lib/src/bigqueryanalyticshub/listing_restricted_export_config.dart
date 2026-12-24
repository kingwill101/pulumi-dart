// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListingRestrictedExportConfig({
  /// If true, enable restricted export.
  final pulumi.Input<bool?>? enabled,

  /// (Output)
  /// If true, restrict direct table access(read api/tabledata.list) on linked table.
  final pulumi.Input<bool?>? restrictDirectTableAccess,

  /// If true, restrict export of query result derived from restricted linked dataset table.
  final pulumi.Input<bool?>? restrictQueryResult,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'restrictDirectTableAccess': ?restrictDirectTableAccess,
      'restrictQueryResult': ?restrictQueryResult,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      restrictDirectTableAccess: pulumi.decodeOptionalInput(
        map['restrictDirectTableAccess'],
        pulumi.decodeBool,
      ),
      restrictQueryResult: pulumi.decodeOptionalInput(
        map['restrictQueryResult'],
        pulumi.decodeBool,
      ),
    );
  }
}
