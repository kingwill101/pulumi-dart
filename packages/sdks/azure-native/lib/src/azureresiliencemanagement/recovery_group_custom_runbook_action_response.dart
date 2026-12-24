// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'associated_identity_response.dart';

/// Defines a custom runbook action for the recovery orchestration group.
class const RecoveryGroupCustomRunbookActionResponse({
  /// The ARM Resource ID of the resource that includes the actionable script, such as a Runbook in an Automation Account.
  final pulumi.Input<String?>? actionResourceId,

  /// The identity associated with actionResourceId for RBAC.
  final pulumi.Input<AssociatedIdentityResponse?>? associatedIdentity,

  /// A description of the recovery orchestration group action, containing the instructions to be performed during this action.
  final pulumi.Input<String?>? description,

  /// The name of the recovery orchestration group action.
  required final pulumi.Input<String> name,

  /// Key-value parameters for the operation.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// The maximum amount of time, in minutes, allowed for the action to complete before it times out.
  required final pulumi.Input<int> timeoutInMinutes,

  /// Specifies the type of recovery orchestration group actions.
  /// Expected value is 'CustomRunbook'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionResourceId': ?actionResourceId,
      'associatedIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            AssociatedIdentityResponse,
            Map<String, dynamic>
          >(associatedIdentity, (value) => value.toMap()),
      'description': ?description,
      'name': name,
      'parameters': ?parameters,
      'timeoutInMinutes': timeoutInMinutes,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionResourceId: pulumi.decodeOptionalInput(
        map['actionResourceId'],
        pulumi.decodeString,
      ),
      associatedIdentity: pulumi.decodeOptionalObjectInput(
        map['associatedIdentity'],
        AssociatedIdentityResponse.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeoutInMinutes: pulumi.decodeInput(
        map['timeoutInMinutes'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
