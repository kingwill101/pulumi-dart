// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CentralizationRuleForOrganizationRuleDestinationDestinationLogsConfigurationTagPropagationConfiguration({
  /// ARN of the IAM role that the service assumes to propagate source resource tags to centralized destination log groups.
  required final pulumi.Input<String> destinationRoleArn,

  /// Strategy for resolving tag conflicts when propagating tags to destination log groups. Valid values: `IN_SYNC`, `ADD_ONLY`, `UPDATE_SYNC`.
  final pulumi.Input<String?>? tagConflictResolutionStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationRoleArn': destinationRoleArn,
      'tagConflictResolutionStrategy': ?tagConflictResolutionStrategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationRoleArn: pulumi.decodeInput(
        map['destinationRoleArn'],
        pulumi.decodeString,
      ),
      tagConflictResolutionStrategy: pulumi.decodeOptionalInput(
        map['tagConflictResolutionStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
