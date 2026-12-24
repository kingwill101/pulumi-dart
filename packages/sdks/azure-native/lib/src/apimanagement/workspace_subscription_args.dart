// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_state.dart';

/// {@template pulumi_apimanagement_workspace_subscription_args_doc}
/// The set of arguments for WorkspaceSubscription.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_workspace_subscription_args_doc}
class const WorkspaceSubscriptionArgs({
  /// Determines whether tracing can be enabled
  final pulumi.Input<bool?>? allowTracing,

  /// Determines the type of application which send the create user request. Default is legacy publisher portal.
  final pulumi.Input<String?>? appType,

  /// Subscription name.
  required final pulumi.Input<String> displayName,

  /// Notify change in Subscription State.
  /// - If false, do not send any email notification for change of state of subscription
  /// - If true, send email notification of change of state of subscription
  final pulumi.Input<bool?>? notify,

  /// User (user id path) for whom subscription is being created in form /users/{userId}
  final pulumi.Input<String?>? ownerId,

  /// Primary subscription key. If not specified during request key will be generated automatically.
  final pulumi.Input<String?>? primaryKey,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Scope like /products/{productId} or /apis or /apis/{apiId}.
  required final pulumi.Input<String> scope,

  /// Secondary subscription key. If not specified during request key will be generated automatically.
  final pulumi.Input<String?>? secondaryKey,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Subscription entity Identifier. The entity represents the association between a user and a product in API Management.
  final pulumi.Input<String?>? sid,

  /// Initial subscription state. If no value is specified, subscription is created with Submitted state. Possible states are * active – the subscription is active, * suspended – the subscription is blocked, and the subscriber cannot call any APIs of the product, * submitted – the subscription request has been made by the developer, but has not yet been approved or rejected, * rejected – the subscription request has been denied by an administrator, * cancelled – the subscription has been cancelled by the developer or administrator, * expired – the subscription reached its expiration date and was deactivated.
  final pulumi.Input<SubscriptionState?>? state,

  /// Workspace identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowTracing': ?allowTracing,
      'appType': ?appType,
      'displayName': displayName,
      'notify': ?notify,
      'ownerId': ?ownerId,
      'primaryKey': ?primaryKey,
      'resourceGroupName': resourceGroupName,
      'scope': scope,
      'secondaryKey': ?secondaryKey,
      'serviceName': serviceName,
      'sid': ?sid,
      'state': ?pulumi.Input.mapOptionalInputValue<SubscriptionState, String>(
        state,
        (value) => value.wireValue,
      ),
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowTracing: pulumi.decodeOptionalInput(
        map['allowTracing'],
        pulumi.decodeBool,
      ),
      appType: pulumi.decodeOptionalInput(map['appType'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      notify: pulumi.decodeOptionalInput(map['notify'], pulumi.decodeBool),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      primaryKey: pulumi.decodeOptionalInput(
        map['primaryKey'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      secondaryKey: pulumi.decodeOptionalInput(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      sid: pulumi.decodeOptionalInput(map['sid'], pulumi.decodeString),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        SubscriptionState.fromValue,
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
