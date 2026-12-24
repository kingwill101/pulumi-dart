// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The resource move policy.
class const ResourceTypeRegistrationPropertiesResourceMovePolicyResponse({
  /// Whether cross resource group move is enabled.
  final pulumi.Input<bool?>? crossResourceGroupMoveEnabled,

  /// Whether cross subscription move is enabled.
  final pulumi.Input<bool?>? crossSubscriptionMoveEnabled,

  /// Whether validation is required.
  final pulumi.Input<bool?>? validationRequired,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossResourceGroupMoveEnabled': ?crossResourceGroupMoveEnabled,
      'crossSubscriptionMoveEnabled': ?crossSubscriptionMoveEnabled,
      'validationRequired': ?validationRequired,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossResourceGroupMoveEnabled: pulumi.decodeOptionalInput(
        map['crossResourceGroupMoveEnabled'],
        pulumi.decodeBool,
      ),
      crossSubscriptionMoveEnabled: pulumi.decodeOptionalInput(
        map['crossSubscriptionMoveEnabled'],
        pulumi.decodeBool,
      ),
      validationRequired: pulumi.decodeOptionalInput(
        map['validationRequired'],
        pulumi.decodeBool,
      ),
    );
  }
}
