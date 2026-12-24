// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assignment_dynamic_scope_filter.dart';

/// Input properties used for looking up and filtering AssignmentDynamicScope resources.
class const AssignmentDynamicScopeState({
  /// A `filter` block as defined below.
  final pulumi.Input<AssignmentDynamicScopeFilter?>? filter,

  /// The ID of the Maintenance Configuration Resource. Changing this forces a new Dynamic Maintenance Assignment to be created.
  final pulumi.Input<String?>? maintenanceConfigurationId,

  /// The name which should be used for this Dynamic Maintenance Assignment. Changing this forces a new Dynamic Maintenance Assignment to be created.
  ///
  /// &gt; **Note:** The `name` must be unique per subscription.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            AssignmentDynamicScopeFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'maintenanceConfigurationId': ?maintenanceConfigurationId,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        AssignmentDynamicScopeFilter.fromMap,
      ),
      maintenanceConfigurationId: pulumi.decodeOptionalInput(
        map['maintenanceConfigurationId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
