// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_policy_orchestrator_for_folder_orchestration_scope_selector_location_selector.dart';
import 'v2_policy_orchestrator_for_folder_orchestration_scope_selector_resource_hierarchy_selector.dart';

class const V2PolicyOrchestratorForFolderOrchestrationScopeSelector({
  /// Selector containing locations in scope.
  /// Structure is documented below.
  final pulumi.Input<
    V2PolicyOrchestratorForFolderOrchestrationScopeSelectorLocationSelector?
  >?
  locationSelector,

  /// Selector containing Cloud Resource Manager resource hierarchy nodes.
  /// Structure is documented below.
  final pulumi.Input<
    V2PolicyOrchestratorForFolderOrchestrationScopeSelectorResourceHierarchySelector?
  >?
  resourceHierarchySelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locationSelector':
          ?pulumi.Input.mapOptionalInputValue<
            V2PolicyOrchestratorForFolderOrchestrationScopeSelectorLocationSelector,
            Map<String, dynamic>
          >(locationSelector, (value) => value.toMap()),
      'resourceHierarchySelector':
          ?pulumi.Input.mapOptionalInputValue<
            V2PolicyOrchestratorForFolderOrchestrationScopeSelectorResourceHierarchySelector,
            Map<String, dynamic>
          >(resourceHierarchySelector, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locationSelector: pulumi.decodeOptionalObjectInput(
        map['locationSelector'],
        V2PolicyOrchestratorForFolderOrchestrationScopeSelectorLocationSelector
            .fromMap,
      ),
      resourceHierarchySelector: pulumi.decodeOptionalObjectInput(
        map['resourceHierarchySelector'],
        V2PolicyOrchestratorForFolderOrchestrationScopeSelectorResourceHierarchySelector
            .fromMap,
      ),
    );
  }
}
