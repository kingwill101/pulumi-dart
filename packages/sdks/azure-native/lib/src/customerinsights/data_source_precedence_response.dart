// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The data source precedence is a way to know the precedence of each data source.
class const DataSourcePrecedenceResponse({
  /// The data source reference id.
  required final pulumi.Input<String> dataSourceReferenceId,

  /// The data source type.
  required final pulumi.Input<String> dataSourceType,

  /// The data source ID.
  required final pulumi.Input<int> id,

  /// The data source name
  required final pulumi.Input<String> name,

  /// the precedence value.
  final pulumi.Input<int?>? precedence,

  /// The data source status.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSourceReferenceId': dataSourceReferenceId,
      'dataSourceType': dataSourceType,
      'id': id,
      'name': name,
      'precedence': ?precedence,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSourceReferenceId: pulumi.decodeInput(
        map['dataSourceReferenceId'],
        pulumi.decodeString,
      ),
      dataSourceType: pulumi.decodeInput(
        map['dataSourceType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      precedence: pulumi.decodeOptionalInput(
        map['precedence'],
        pulumi.decodeInt,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
