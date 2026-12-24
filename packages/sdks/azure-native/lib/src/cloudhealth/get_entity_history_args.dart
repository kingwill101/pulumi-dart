// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudhealth_get_entity_history_args_doc}
/// Arguments for getEntityHistory.
/// {@endtemplate}
/// {@macro pulumi_cloudhealth_get_entity_history_args_doc}
class const GetEntityHistoryArgs({
  /// End time for the history query. Defaults to now if not specified.
  final pulumi.Input<String?>? endAt,

  /// Name of the entity. Must be unique within a health model.
  required final pulumi.Input<String> entityName,

  /// Name of health model resource
  required final pulumi.Input<String> healthModelName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Start time for the history query. Defaults to 24 hours ago if not specified.
  final pulumi.Input<String?>? startAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endAt': ?endAt,
      'entityName': entityName,
      'healthModelName': healthModelName,
      'resourceGroupName': resourceGroupName,
      'startAt': ?startAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endAt: pulumi.decodeOptionalInput(map['endAt'], pulumi.decodeString),
      entityName: pulumi.decodeInput(map['entityName'], pulumi.decodeString),
      healthModelName: pulumi.decodeInput(
        map['healthModelName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      startAt: pulumi.decodeOptionalInput(map['startAt'], pulumi.decodeString),
    );
  }
}
