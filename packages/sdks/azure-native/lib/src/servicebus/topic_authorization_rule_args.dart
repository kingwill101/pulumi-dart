// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_rights.dart';

/// {@template pulumi_servicebus_topic_authorization_rule_args_doc}
/// The set of arguments for TopicAuthorizationRule.
/// {@endtemplate}
/// {@macro pulumi_servicebus_topic_authorization_rule_args_doc}
class const TopicAuthorizationRuleArgs({
  /// The authorization rule name.
  final pulumi.Input<String?>? authorizationRuleName,

  /// The namespace name
  required final pulumi.Input<String> namespaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The rights associated with the rule.
  required final pulumi.Input<List<AccessRights>> rights,

  /// The topic name.
  required final pulumi.Input<String> topicName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationRuleName': ?authorizationRuleName,
      'namespaceName': namespaceName,
      'resourceGroupName': resourceGroupName,
      'rights': pulumi.Input.mapInputValue<List<AccessRights>, List<String>>(
        rights,
        (value) => pulumi.Input.encodeList<AccessRights, String>(
          value,
          (value) => value.wireValue,
        ),
      ),
      'topicName': topicName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationRuleName: pulumi.decodeOptionalInput(
        map['authorizationRuleName'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rights: pulumi.decodeInput(
        map['rights'],
        (value) => pulumi.decodeEnumList(value, AccessRights.fromValue),
      ),
      topicName: pulumi.decodeInput(map['topicName'], pulumi.decodeString),
    );
  }
}
