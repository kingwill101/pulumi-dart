// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_product_product_args_doc}
/// The set of arguments for Product.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_product_product_args_doc}
class const ProductArgs({
  /// The name of the API Management Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementName,

  /// Do subscribers need to be approved prior to being able to use the Product?
  ///
  /// &gt; **Note:** `approvalRequired` can only be set when `subscriptionRequired` is set to `true`.
  final pulumi.Input<bool?>? approvalRequired,

  /// A description of this Product, which may include HTML formatting tags.
  final pulumi.Input<String?>? description,

  /// The Display Name for this API Management Product.
  required final pulumi.Input<String> displayName,

  /// The Identifier for this Product, which must be unique within the API Management Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> productId,

  /// Is this Product Published?
  required final pulumi.Input<bool> published,

  /// The name of the Resource Group in which the API Management Service should be exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Is a Subscription required to access API's included in this Product? Defaults to `true`.
  final pulumi.Input<bool?>? subscriptionRequired,

  /// The number of subscriptions a user can have to this Product at the same time.
  ///
  /// &gt; **Note:** `subscriptionsLimit` can only be set when `subscriptionRequired` is set to `true`.
  final pulumi.Input<int?>? subscriptionsLimit,

  /// The Terms and Conditions for this Product, which must be accepted by Developers before they can begin the Subscription process.
  final pulumi.Input<String?>? terms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': apiManagementName,
      'approvalRequired': ?approvalRequired,
      'description': ?description,
      'displayName': displayName,
      'productId': productId,
      'published': published,
      'resourceGroupName': resourceGroupName,
      'subscriptionRequired': ?subscriptionRequired,
      'subscriptionsLimit': ?subscriptionsLimit,
      'terms': ?terms,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      approvalRequired: pulumi.decodeOptionalInput(
        map['approvalRequired'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      published: pulumi.decodeInput(map['published'], pulumi.decodeBool),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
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
    );
  }
}
