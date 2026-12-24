// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_notificationhubs_notification_hub_authorization_rule_args_doc}
/// The set of arguments for NotificationHubAuthorizationRule.
/// {@endtemplate}
/// {@macro pulumi_notificationhubs_notification_hub_authorization_rule_args_doc}
class const NotificationHubAuthorizationRuleArgs({
  /// Authorization Rule Name
  final pulumi.Input<String?>? authorizationRuleName,
  final pulumi.Input<String?>? location,

  /// Namespace name
  required final pulumi.Input<String> namespaceName,

  /// Notification Hub name
  required final pulumi.Input<String> notificationHubName,

  /// Gets a base64-encoded 256-bit primary key for signing and
  /// validating the SAS token.
  final pulumi.Input<String?>? primaryKey,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets the rights associated with the rule.
  required final pulumi.Input<List<dynamic>> rights,

  /// Gets a base64-encoded 256-bit primary key for signing and
  /// validating the SAS token.
  final pulumi.Input<String?>? secondaryKey,
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationRuleName': ?authorizationRuleName,
      'location': ?location,
      'namespaceName': namespaceName,
      'notificationHubName': notificationHubName,
      'primaryKey': ?primaryKey,
      'resourceGroupName': resourceGroupName,
      'rights': rights,
      'secondaryKey': ?secondaryKey,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationRuleName: pulumi.decodeOptionalInput(
        map['authorizationRuleName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      notificationHubName: pulumi.decodeInput(
        map['notificationHubName'],
        pulumi.decodeString,
      ),
      primaryKey: pulumi.decodeOptionalInput(
        map['primaryKey'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rights: pulumi.decodeInput(
        map['rights'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      secondaryKey: pulumi.decodeOptionalInput(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
