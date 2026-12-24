// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_set_rule_action_add_header.dart';
import 'rule_set_rule_action_archive.dart';
import 'rule_set_rule_action_bounce.dart';
import 'rule_set_rule_action_deliver_to_mailbox.dart';
import 'rule_set_rule_action_deliver_to_qbusiness.dart';
import 'rule_set_rule_action_invoke_lambda.dart';
import 'rule_set_rule_action_publish_to_sns.dart';
import 'rule_set_rule_action_relay.dart';
import 'rule_set_rule_action_replace_recipient.dart';
import 'rule_set_rule_action_send.dart';
import 'rule_set_rule_action_write_to_s3.dart';

class const RuleSetRuleAction({
  /// Adds a header to the email. See `addHeader` Block.
  final pulumi.Input<RuleSetRuleActionAddHeader?>? addHeader,

  /// Archives the email. See `archive` Block.
  final pulumi.Input<RuleSetRuleActionArchive?>? archive,

  /// Sends a bounce response. See `bounce` Block.
  final pulumi.Input<RuleSetRuleActionBounce?>? bounce,

  /// Delivers the email to a WorkMail mailbox. See `deliverToMailbox` Block.
  final pulumi.Input<RuleSetRuleActionDeliverToMailbox?>? deliverToMailbox,

  /// Delivers the email to an Amazon Q Business application. See `deliverToQBusiness` Block.
  final pulumi.Input<RuleSetRuleActionDeliverToQBusiness?>? deliverToQBusiness,

  /// Stops rule evaluation and drops the email.
  final pulumi.Input<Map<String, dynamic>?>? drop,

  /// Invokes a Lambda function. See `invokeLambda` Block.
  final pulumi.Input<RuleSetRuleActionInvokeLambda?>? invokeLambda,

  /// Publishes the email to an SNS topic. See `publishToSns` Block.
  final pulumi.Input<RuleSetRuleActionPublishToSns?>? publishToSns,

  /// Relays the email to an SMTP server. See `relay` Block.
  final pulumi.Input<RuleSetRuleActionRelay?>? relay,

  /// Replaces envelope recipients. See `replaceRecipient` Block.
  final pulumi.Input<RuleSetRuleActionReplaceRecipient?>? replaceRecipient,

  /// Sends the email to the internet. See `send` Block.
  final pulumi.Input<RuleSetRuleActionSend?>? send,

  /// Writes the email MIME content to an S3 bucket. See `writeToS3` Block.
  final pulumi.Input<RuleSetRuleActionWriteToS3?>? writeToS3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addHeader':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleActionAddHeader,
            Map<String, dynamic>
          >(addHeader, (value) => value.toMap()),
      'archive':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleActionArchive,
            Map<String, dynamic>
          >(archive, (value) => value.toMap()),
      'bounce':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleActionBounce,
            Map<String, dynamic>
          >(bounce, (value) => value.toMap()),
      'deliverToMailbox':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleActionDeliverToMailbox,
            Map<String, dynamic>
          >(deliverToMailbox, (value) => value.toMap()),
      'deliverToQBusiness':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleActionDeliverToQBusiness,
            Map<String, dynamic>
          >(deliverToQBusiness, (value) => value.toMap()),
      'drop': ?drop,
      'invokeLambda':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleActionInvokeLambda,
            Map<String, dynamic>
          >(invokeLambda, (value) => value.toMap()),
      'publishToSns':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleActionPublishToSns,
            Map<String, dynamic>
          >(publishToSns, (value) => value.toMap()),
      'relay':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleActionRelay,
            Map<String, dynamic>
          >(relay, (value) => value.toMap()),
      'replaceRecipient':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleActionReplaceRecipient,
            Map<String, dynamic>
          >(replaceRecipient, (value) => value.toMap()),
      'send':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleActionSend,
            Map<String, dynamic>
          >(send, (value) => value.toMap()),
      'writeToS3':
          ?pulumi.Input.mapOptionalInputValue<
            RuleSetRuleActionWriteToS3,
            Map<String, dynamic>
          >(writeToS3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addHeader: pulumi.decodeOptionalObjectInput(
        map['addHeader'],
        RuleSetRuleActionAddHeader.fromMap,
      ),
      archive: pulumi.decodeOptionalObjectInput(
        map['archive'],
        RuleSetRuleActionArchive.fromMap,
      ),
      bounce: pulumi.decodeOptionalObjectInput(
        map['bounce'],
        RuleSetRuleActionBounce.fromMap,
      ),
      deliverToMailbox: pulumi.decodeOptionalObjectInput(
        map['deliverToMailbox'],
        RuleSetRuleActionDeliverToMailbox.fromMap,
      ),
      deliverToQBusiness: pulumi.decodeOptionalObjectInput(
        map['deliverToQBusiness'],
        RuleSetRuleActionDeliverToQBusiness.fromMap,
      ),
      drop: pulumi.decodeOptionalInput(
        map['drop'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      invokeLambda: pulumi.decodeOptionalObjectInput(
        map['invokeLambda'],
        RuleSetRuleActionInvokeLambda.fromMap,
      ),
      publishToSns: pulumi.decodeOptionalObjectInput(
        map['publishToSns'],
        RuleSetRuleActionPublishToSns.fromMap,
      ),
      relay: pulumi.decodeOptionalObjectInput(
        map['relay'],
        RuleSetRuleActionRelay.fromMap,
      ),
      replaceRecipient: pulumi.decodeOptionalObjectInput(
        map['replaceRecipient'],
        RuleSetRuleActionReplaceRecipient.fromMap,
      ),
      send: pulumi.decodeOptionalObjectInput(
        map['send'],
        RuleSetRuleActionSend.fromMap,
      ),
      writeToS3: pulumi.decodeOptionalObjectInput(
        map['writeToS3'],
        RuleSetRuleActionWriteToS3.fromMap,
      ),
    );
  }
}
