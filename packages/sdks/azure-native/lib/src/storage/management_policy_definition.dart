// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_policy_action.dart';
import 'management_policy_filter.dart';

/// An object that defines the Lifecycle rule. Each definition is made up with a filters set and an actions set.
class const ManagementPolicyDefinition({
  /// An object that defines the action set.
  required final pulumi.Input<ManagementPolicyAction> actions,

  /// An object that defines the filter set.
  final pulumi.Input<ManagementPolicyFilter?>? filters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            ManagementPolicyAction,
            Map<String, dynamic>
          >(actions, (value) => value.toMap()),
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementPolicyFilter,
            Map<String, dynamic>
          >(filters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeObjectInput(
        map['actions'],
        ManagementPolicyAction.fromMap,
      ),
      filters: pulumi.decodeOptionalObjectInput(
        map['filters'],
        ManagementPolicyFilter.fromMap,
      ),
    );
  }
}
