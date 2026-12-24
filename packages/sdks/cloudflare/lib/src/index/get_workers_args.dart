// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_workers_get_workers_args_doc}
/// Arguments for getWorkers.
/// {@endtemplate}
/// {@macro pulumi_index_get_workers_get_workers_args_doc}
class const GetWorkersArgs({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Sort direction.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? order,

  /// Property to sort results by.
  /// Available values: "deployed*on", "updated*on", "createdOn", "name".
  final pulumi.Input<String?>? orderBy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'order': ?order,
      'orderBy': ?orderBy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      orderBy: pulumi.decodeOptionalInput(map['orderBy'], pulumi.decodeString),
    );
  }
}
