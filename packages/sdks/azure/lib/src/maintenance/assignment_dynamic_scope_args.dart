// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assignment_dynamic_scope_filter.dart';

/// {@template pulumi_maintenance_assignment_dynamic_scope_assignment_dynamic_scope_args_doc}
/// The set of arguments for AssignmentDynamicScope.
/// {@endtemplate}
/// {@macro pulumi_maintenance_assignment_dynamic_scope_assignment_dynamic_scope_args_doc}
class const AssignmentDynamicScopeArgs({
  /// A `filter` block as defined below.
  required final pulumi.Input<AssignmentDynamicScopeFilter> filter,

  /// The ID of the Maintenance Configuration Resource. Changing this forces a new Dynamic Maintenance Assignment to be created.
  required final pulumi.Input<String> maintenanceConfigurationId,

  /// The name which should be used for this Dynamic Maintenance Assignment. Changing this forces a new Dynamic Maintenance Assignment to be created.
  ///
  /// &gt; **Note:** The `name` must be unique per subscription.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter':
          pulumi.Input.mapInputValue<
            AssignmentDynamicScopeFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'maintenanceConfigurationId': maintenanceConfigurationId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeObjectInput(
        map['filter'],
        AssignmentDynamicScopeFilter.fromMap,
      ),
      maintenanceConfigurationId: pulumi.decodeInput(
        map['maintenanceConfigurationId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
