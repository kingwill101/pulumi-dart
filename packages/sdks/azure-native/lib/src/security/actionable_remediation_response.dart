// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'category_configuration_response.dart';
import 'target_branch_configuration_response.dart';

/// Configuration payload for PR Annotations.
class const ActionableRemediationResponse({
  /// Repository branch configuration for PR Annotations.
  final pulumi.Input<TargetBranchConfigurationResponse?>? branchConfiguration,

  /// Gets or sets list of categories and severity levels.
  final pulumi.Input<List<CategoryConfigurationResponse>?>?
  categoryConfigurations,

  /// Update Settings.
  ///
  /// Enabled - Resource should inherit configurations from parent.
  /// Disabled - Resource should not inherit configurations from parent.
  final pulumi.Input<String?>? inheritFromParentState,

  /// ActionableRemediation Setting.
  /// None - the setting was never set.
  /// Enabled - ActionableRemediation is enabled.
  /// Disabled - ActionableRemediation is disabled.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branchConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TargetBranchConfigurationResponse,
            Map<String, dynamic>
          >(branchConfiguration, (value) => value.toMap()),
      'categoryConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<CategoryConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            categoryConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  CategoryConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inheritFromParentState': ?inheritFromParentState,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branchConfiguration: pulumi.decodeOptionalObjectInput(
        map['branchConfiguration'],
        TargetBranchConfigurationResponse.fromMap,
      ),
      categoryConfigurations: pulumi.decodeOptionalInput(
        map['categoryConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          CategoryConfigurationResponse.fromMap,
        ),
      ),
      inheritFromParentState: pulumi.decodeOptionalInput(
        map['inheritFromParentState'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
