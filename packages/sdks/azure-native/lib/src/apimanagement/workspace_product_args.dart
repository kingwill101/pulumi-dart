// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'product_state.dart';

/// {@template pulumi_apimanagement_workspace_product_args_doc}
/// The set of arguments for WorkspaceProduct.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_workspace_product_args_doc}
class const WorkspaceProductArgs({
  /// whether subscription approval is required. If false, new subscriptions will be approved automatically enabling developers to call the product’s APIs immediately after subscribing. If true, administrators must manually approve the subscription before the developer can any of the product’s APIs. Can be present only if subscriptionRequired property is present and has a value of false.
  final pulumi.Input<bool?>? approvalRequired,

  /// Product description. May include HTML formatting tags.
  final pulumi.Input<String?>? description,

  /// Product name.
  required final pulumi.Input<String> displayName,

  /// Product identifier. Must be unique in the current API Management service instance.
  final pulumi.Input<String?>? productId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// whether product is published or not. Published products are discoverable by users of developer portal. Non published products are visible only to administrators. Default state of Product is notPublished.
  final pulumi.Input<ProductState?>? state,

  /// Whether a product subscription is required for accessing APIs included in this product. If true, the product is referred to as "protected" and a valid subscription key is required for a request to an API included in the product to succeed. If false, the product is referred to as "open" and requests to an API included in the product can be made without a subscription key. If property is omitted when creating a new product it's value is assumed to be true.
  final pulumi.Input<bool?>? subscriptionRequired,

  /// Whether the number of subscriptions a user can have to this product at the same time. Set to null or omit to allow unlimited per user subscriptions. Can be present only if subscriptionRequired property is present and has a value of false.
  final pulumi.Input<int?>? subscriptionsLimit,

  /// Product terms of use. Developers trying to subscribe to the product will be presented and required to accept these terms before they can complete the subscription process.
  final pulumi.Input<String?>? terms,

  /// Workspace identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalRequired': ?approvalRequired,
      'description': ?description,
      'displayName': displayName,
      'productId': ?productId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'state': ?pulumi.Input.mapOptionalInputValue<ProductState, String>(
        state,
        (value) => value.wireValue,
      ),
      'subscriptionRequired': ?subscriptionRequired,
      'subscriptionsLimit': ?subscriptionsLimit,
      'terms': ?terms,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalRequired: pulumi.decodeOptionalInput(
        map['approvalRequired'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      productId: pulumi.decodeOptionalInput(
        map['productId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        ProductState.fromValue,
      ),
      subscriptionRequired: pulumi.decodeOptionalInput(
        map['subscriptionRequired'],
        pulumi.decodeBool,
      ),
      subscriptionsLimit: pulumi.decodeOptionalInput(
        map['subscriptionsLimit'],
        pulumi.decodeInt,
      ),
      terms: pulumi.decodeOptionalInput(map['terms'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
