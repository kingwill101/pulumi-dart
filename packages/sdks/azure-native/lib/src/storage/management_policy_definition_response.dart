// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_policy_action_response.dart';
import 'management_policy_filter_response.dart';

/// An object that defines the Lifecycle rule. Each definition is made up with a filters set and an actions set.
class const ManagementPolicyDefinitionResponse({
  /// An object that defines the action set.
  required final pulumi.Input<ManagementPolicyActionResponse> actions,

  /// An object that defines the filter set.
  final pulumi.Input<ManagementPolicyFilterResponse?>? filters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            ManagementPolicyActionResponse,
            Map<String, dynamic>
          >(actions, (value) => value.toMap()),
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementPolicyFilterResponse,
            Map<String, dynamic>
          >(filters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeObjectInput(
        map['actions'],
        ManagementPolicyActionResponse.fromMap,
      ),
      filters: pulumi.decodeOptionalObjectInput(
        map['filters'],
        ManagementPolicyFilterResponse.fromMap,
      ),
    );
  }
}
