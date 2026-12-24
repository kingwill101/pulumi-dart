// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_organizations_get_entity_path_get_entity_path_args_doc}
/// Arguments for getEntityPath.
/// {@endtemplate}
/// {@macro pulumi_organizations_get_entity_path_get_entity_path_args_doc}
class const GetEntityPathArgs({
  /// Entity ID. Must be an organizational unit (OU) or AWS account ID.
  required final pulumi.Input<String> entityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'entityId': entityId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityId: pulumi.decodeInput(map['entityId'], pulumi.decodeString),
    );
  }
}
