// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'receipt_rule_add_header_action.dart';
import 'receipt_rule_bounce_action.dart';
import 'receipt_rule_lambda_action.dart';
import 'receipt_rule_s3_action.dart';
import 'receipt_rule_sns_action.dart';
import 'receipt_rule_stop_action.dart';
import 'receipt_rule_workmail_action.dart';

/// Input properties used for looking up and filtering ReceiptRule resources.
class const ReceiptRuleState({
  /// Configuration block for adding a header to received emails. Detailed below.
  final pulumi.Input<List<ReceiptRuleAddHeaderAction>?>? addHeaderActions,

  /// Name of the rule to place this rule after.
  final pulumi.Input<String?>? after,

  /// SES receipt rule ARN.
  final pulumi.Input<String?>? arn,

  /// Configuration block for rejecting received emails. Detailed below.
  final pulumi.Input<List<ReceiptRuleBounceAction>?>? bounceActions,

  /// If true, the rule will be enabled.
  final pulumi.Input<bool?>? enabled,

  /// Configuration block for calling an AWS Lambda function. Detailed below.
  final pulumi.Input<List<ReceiptRuleLambdaAction>?>? lambdaActions,

  /// Name of the rule.
  final pulumi.Input<String?>? name,

  /// List of email addresses.
  final pulumi.Input<List<String>?>? recipients,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the rule set.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? ruleSetName,

  /// Configuration block for storing received emails in an S3 bucket. Detailed below.
  final pulumi.Input<List<ReceiptRuleS3Action>?>? s3Actions,

  /// If true, incoming emails will be scanned for spam and viruses.
  final pulumi.Input<bool?>? scanEnabled,

  /// Configuration block for publishing to an SNS topic. Detailed below.
  final pulumi.Input<List<ReceiptRuleSnsAction>?>? snsActions,

  /// Configuration block for terminating the evaluation of the receipt rule set. Detailed below.
  final pulumi.Input<List<ReceiptRuleStopAction>?>? stopActions,

  /// `Require` or `Optional`.
  final pulumi.Input<String?>? tlsPolicy,

  /// Configuration block for calling Amazon WorkMail. Detailed below.
  final pulumi.Input<List<ReceiptRuleWorkmailAction>?>? workmailActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addHeaderActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReceiptRuleAddHeaderAction>,
            List<Map<String, dynamic>>
          >(
            addHeaderActions,
            (value) =>
                pulumi.Input.encodeList<
                  ReceiptRuleAddHeaderAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'after': ?after,
      'arn': ?arn,
      'bounceActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReceiptRuleBounceAction>,
            List<Map<String, dynamic>>
          >(
            bounceActions,
            (value) =>
                pulumi.Input.encodeList<
                  ReceiptRuleBounceAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': ?enabled,
      'lambdaActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReceiptRuleLambdaAction>,
            List<Map<String, dynamic>>
          >(
            lambdaActions,
            (value) =>
                pulumi.Input.encodeList<
                  ReceiptRuleLambdaAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'recipients': ?recipients,
      'region': ?region,
      'ruleSetName': ?ruleSetName,
      's3Actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReceiptRuleS3Action>,
            List<Map<String, dynamic>>
          >(
            s3Actions,
            (value) =>
                pulumi.Input.encodeList<
                  ReceiptRuleS3Action,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scanEnabled': ?scanEnabled,
      'snsActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReceiptRuleSnsAction>,
            List<Map<String, dynamic>>
          >(
            snsActions,
            (value) =>
                pulumi.Input.encodeList<
                  ReceiptRuleSnsAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stopActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReceiptRuleStopAction>,
            List<Map<String, dynamic>>
          >(
            stopActions,
            (value) =>
                pulumi.Input.encodeList<
                  ReceiptRuleStopAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tlsPolicy': ?tlsPolicy,
      'workmailActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReceiptRuleWorkmailAction>,
            List<Map<String, dynamic>>
          >(
            workmailActions,
            (value) =>
                pulumi.Input.encodeList<
                  ReceiptRuleWorkmailAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addHeaderActions: pulumi.decodeOptionalInput(
        map['addHeaderActions'],
        (value) =>
            pulumi.decodeObjectList(value, ReceiptRuleAddHeaderAction.fromMap),
      ),
      after: pulumi.decodeOptionalInput(map['after'], pulumi.decodeString),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      bounceActions: pulumi.decodeOptionalInput(
        map['bounceActions'],
        (value) =>
            pulumi.decodeObjectList(value, ReceiptRuleBounceAction.fromMap),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      lambdaActions: pulumi.decodeOptionalInput(
        map['lambdaActions'],
        (value) =>
            pulumi.decodeObjectList(value, ReceiptRuleLambdaAction.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      recipients: pulumi.decodeOptionalInput(
        map['recipients'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleSetName: pulumi.decodeOptionalInput(
        map['ruleSetName'],
        pulumi.decodeString,
      ),
      s3Actions: pulumi.decodeOptionalInput(
        map['s3Actions'],
        (value) => pulumi.decodeObjectList(value, ReceiptRuleS3Action.fromMap),
      ),
      scanEnabled: pulumi.decodeOptionalInput(
        map['scanEnabled'],
        pulumi.decodeBool,
      ),
      snsActions: pulumi.decodeOptionalInput(
        map['snsActions'],
        (value) => pulumi.decodeObjectList(value, ReceiptRuleSnsAction.fromMap),
      ),
      stopActions: pulumi.decodeOptionalInput(
        map['stopActions'],
        (value) =>
            pulumi.decodeObjectList(value, ReceiptRuleStopAction.fromMap),
      ),
      tlsPolicy: pulumi.decodeOptionalInput(
        map['tlsPolicy'],
        pulumi.decodeString,
      ),
      workmailActions: pulumi.decodeOptionalInput(
        map['workmailActions'],
        (value) =>
            pulumi.decodeObjectList(value, ReceiptRuleWorkmailAction.fromMap),
      ),
    );
  }
}
