// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Restricted export config, used to configure restricted export on linked dataset.
class const RestrictedExportConfigAnalyticshubV1beta1({
  /// Optional. If true, enable restricted export.
  final pulumi.Input<bool?>? enabled,

  /// Optional. If true, restrict export of query result derived from restricted linked dataset table.
  final pulumi.Input<bool?>? restrictQueryResult,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'restrictQueryResult': ?restrictQueryResult,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      restrictQueryResult: pulumi.decodeOptionalInput(
        map['restrictQueryResult'],
        pulumi.decodeBool,
      ),
    );
  }
}
