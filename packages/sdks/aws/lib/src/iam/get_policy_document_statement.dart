// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_policy_document_statement_condition.dart';
import 'get_policy_document_statement_not_principal.dart';
import 'get_policy_document_statement_principal.dart';

class const GetPolicyDocumentStatement({
  /// List of actions that this statement either allows or denies. For example, `["ec2:RunInstances", "s3:*"]`.
  final pulumi.Input<List<String>?>? actions,

  /// Configuration block for a condition. Detailed below.
  final pulumi.Input<List<GetPolicyDocumentStatementCondition>?>? conditions,

  /// Whether this statement allows or denies the given actions. Valid values are `Allow` and `Deny`. Defaults to `Allow`.
  final pulumi.Input<String?>? effect,

  /// List of actions that this statement does *not* apply to. Use to apply a policy statement to all actions *except* those listed.
  final pulumi.Input<List<String>?>? notActions,

  /// Like `principals` except these are principals that the statement does *not* apply to.
  final pulumi.Input<List<GetPolicyDocumentStatementNotPrincipal>?>?
  notPrincipals,

  /// List of resource ARNs that this statement does *not* apply to. Use to apply a policy statement to all resources *except* those listed. Conflicts with `resources`.
  final pulumi.Input<List<String>?>? notResources,

  /// Configuration block for principals. Detailed below.
  final pulumi.Input<List<GetPolicyDocumentStatementPrincipal>?>? principals,

  /// List of resource ARNs that this statement applies to. This is required by AWS if used for an IAM policy. Conflicts with `notResources`.
  final pulumi.Input<List<String>?>? resources,

  /// Sid (statement ID) is an identifier for a policy statement.
  final pulumi.Input<String?>? sid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?actions,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetPolicyDocumentStatementCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  GetPolicyDocumentStatementCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'effect': ?effect,
      'notActions': ?notActions,
      'notPrincipals':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetPolicyDocumentStatementNotPrincipal>,
            List<Map<String, dynamic>>
          >(
            notPrincipals,
            (value) =>
                pulumi.Input.encodeList<
                  GetPolicyDocumentStatementNotPrincipal,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'notResources': ?notResources,
      'principals':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetPolicyDocumentStatementPrincipal>,
            List<Map<String, dynamic>>
          >(
            principals,
            (value) =>
                pulumi.Input.encodeList<
                  GetPolicyDocumentStatementPrincipal,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resources': ?resources,
      'sid': ?sid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPolicyDocumentStatementCondition.fromMap,
        ),
      ),
      effect: pulumi.decodeOptionalInput(map['effect'], pulumi.decodeString),
      notActions: pulumi.decodeOptionalInput(
        map['notActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notPrincipals: pulumi.decodeOptionalInput(
        map['notPrincipals'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPolicyDocumentStatementNotPrincipal.fromMap,
        ),
      ),
      notResources: pulumi.decodeOptionalInput(
        map['notResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      principals: pulumi.decodeOptionalInput(
        map['principals'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPolicyDocumentStatementPrincipal.fromMap,
        ),
      ),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sid: pulumi.decodeOptionalInput(map['sid'], pulumi.decodeString),
    );
  }
}
