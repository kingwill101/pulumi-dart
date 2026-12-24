// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_notificationhub_authorization_rule_authorization_rule_args_doc}
/// The set of arguments for AuthorizationRule.
/// {@endtemplate}
/// {@macro pulumi_notificationhub_authorization_rule_authorization_rule_args_doc}
class const AuthorizationRuleArgs({
  /// Does this Authorization Rule have Listen access to the Notification Hub? Defaults to `false`.
  final pulumi.Input<bool?>? listen,

  /// Does this Authorization Rule have Manage access to the Notification Hub? Defaults to `false`.
  ///
  /// &gt; **Note:** If `manage` is set to `true` then both `send` and `listen` must also be set to `true`.
  final pulumi.Input<bool?>? manage,

  /// The name to use for this Authorization Rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Notification Hub Namespace in which the Notification Hub exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> namespaceName,

  /// The name of the Notification Hub for which the Authorization Rule should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> notificationHubName,

  /// The name of the Resource Group in which the Notification Hub Namespace exists. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Does this Authorization Rule have Send access to the Notification Hub? Defaults to `false`.
  final pulumi.Input<bool?>? send,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'listen': ?listen,
      'manage': ?manage,
      'name': ?name,
      'namespaceName': namespaceName,
      'notificationHubName': notificationHubName,
      'resourceGroupName': resourceGroupName,
      'send': ?send,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      listen: pulumi.decodeOptionalInput(map['listen'], pulumi.decodeBool),
      manage: pulumi.decodeOptionalInput(map['manage'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      notificationHubName: pulumi.decodeInput(
        map['notificationHubName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      send: pulumi.decodeOptionalInput(map['send'], pulumi.decodeBool),
    );
  }
}
