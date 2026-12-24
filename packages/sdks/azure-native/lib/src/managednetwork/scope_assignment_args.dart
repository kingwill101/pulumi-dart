// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetwork_scope_assignment_args_doc}
/// The set of arguments for ScopeAssignment.
/// {@endtemplate}
/// {@macro pulumi_managednetwork_scope_assignment_args_doc}
class const ScopeAssignmentArgs({
  /// The managed network ID with scope will be assigned to.
  final pulumi.Input<String?>? assignedManagedNetwork,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The base resource of the scope assignment to create. The scope can be any REST resource instance. For example, use 'subscriptions/{subscription-id}' for a subscription, 'subscriptions/{subscription-id}/resourceGroups/{resource-group-name}' for a resource group, and 'subscriptions/{subscription-id}/resourceGroups/{resource-group-name}/providers/{resource-provider}/{resource-type}/{resource-name}' for a resource.
  required final pulumi.Input<String> scope,

  /// The name of the scope assignment to create.
  final pulumi.Input<String?>? scopeAssignmentName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignedManagedNetwork': ?assignedManagedNetwork,
      'location': ?location,
      'scope': scope,
      'scopeAssignmentName': ?scopeAssignmentName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedManagedNetwork: pulumi.decodeOptionalInput(
        map['assignedManagedNetwork'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      scopeAssignmentName: pulumi.decodeOptionalInput(
        map['scopeAssignmentName'],
        pulumi.decodeString,
      ),
    );
  }
}
