// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_management_list_service_group_ancestors_args_doc}
/// Arguments for listServiceGroupAncestors.
/// {@endtemplate}
/// {@macro pulumi_management_list_service_group_ancestors_args_doc}
class const ListServiceGroupAncestorsArgs({
  /// ServiceGroup Name.
  required final pulumi.Input<String> serviceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serviceGroupName': serviceGroupName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceGroupName: pulumi.decodeInput(
        map['serviceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
