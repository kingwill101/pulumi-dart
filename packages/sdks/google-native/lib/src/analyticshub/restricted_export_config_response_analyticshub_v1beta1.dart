// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Restricted export config, used to configure restricted export on linked dataset.
class const RestrictedExportConfigResponseAnalyticshubV1beta1({
  /// Optional. If true, enable restricted export.
  required final pulumi.Input<bool> enabled,

  /// If true, restrict direct table access(read api/tabledata.list) on linked table.
  required final pulumi.Input<bool> restrictDirectTableAccess,

  /// Optional. If true, restrict export of query result derived from restricted linked dataset table.
  required final pulumi.Input<bool> restrictQueryResult,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'restrictDirectTableAccess': restrictDirectTableAccess,
      'restrictQueryResult': restrictQueryResult,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      restrictDirectTableAccess: pulumi.decodeInput(
        map['restrictDirectTableAccess'],
        pulumi.decodeBool,
      ),
      restrictQueryResult: pulumi.decodeInput(
        map['restrictQueryResult'],
        pulumi.decodeBool,
      ),
    );
  }
}
