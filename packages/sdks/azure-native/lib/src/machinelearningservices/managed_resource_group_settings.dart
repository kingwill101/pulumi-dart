// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_resource_group_assigned_identities.dart';

/// Managed resource group settings
class const ManagedResourceGroupSettings({
  /// List of assigned identities for the managed resource group
  final pulumi.Input<List<ManagedResourceGroupAssignedIdentities>?>?
  assignedIdentities,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignedIdentities':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedResourceGroupAssignedIdentities>,
            List<Map<String, dynamic>>
          >(
            assignedIdentities,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedResourceGroupAssignedIdentities,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedIdentities: pulumi.decodeOptionalInput(
        map['assignedIdentities'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedResourceGroupAssignedIdentities.fromMap,
        ),
      ),
    );
  }
}
