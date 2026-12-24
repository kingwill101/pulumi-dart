// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_action_definition_iam_action_definition.dart';
import 'budget_action_definition_scp_action_definition.dart';
import 'budget_action_definition_ssm_action_definition.dart';

class const BudgetActionDefinition({
  /// AWS Identity and Access Management (IAM) action definition details. See `iamActionDefinition` Block.
  final pulumi.Input<BudgetActionDefinitionIamActionDefinition?>?
  iamActionDefinition,

  /// Service control policies (SCPs) action definition details. See `scpActionDefinition` Block.
  final pulumi.Input<BudgetActionDefinitionScpActionDefinition?>?
  scpActionDefinition,

  /// AWS Systems Manager (SSM) action definition details. See `ssmActionDefinition` Block.
  final pulumi.Input<BudgetActionDefinitionSsmActionDefinition?>?
  ssmActionDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iamActionDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetActionDefinitionIamActionDefinition,
            Map<String, dynamic>
          >(iamActionDefinition, (value) => value.toMap()),
      'scpActionDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetActionDefinitionScpActionDefinition,
            Map<String, dynamic>
          >(scpActionDefinition, (value) => value.toMap()),
      'ssmActionDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetActionDefinitionSsmActionDefinition,
            Map<String, dynamic>
          >(ssmActionDefinition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iamActionDefinition: pulumi.decodeOptionalObjectInput(
        map['iamActionDefinition'],
        BudgetActionDefinitionIamActionDefinition.fromMap,
      ),
      scpActionDefinition: pulumi.decodeOptionalObjectInput(
        map['scpActionDefinition'],
        BudgetActionDefinitionScpActionDefinition.fromMap,
      ),
      ssmActionDefinition: pulumi.decodeOptionalObjectInput(
        map['ssmActionDefinition'],
        BudgetActionDefinitionSsmActionDefinition.fromMap,
      ),
    );
  }
}
