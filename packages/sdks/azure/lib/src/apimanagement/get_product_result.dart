// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getProduct.
class const GetProductResult({
  final String? apiManagementName,

  /// Do subscribers need to be approved prior to being able to use the Product?
  final bool? approvalRequired,

  /// The description of this Product, which may include HTML formatting tags.
  final String? description,

  /// The Display Name for this API Management Product.
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? productId,

  /// Is this Product Published?
  final bool? published,
  final String? resourceGroupName,

  /// Is a Subscription required to access API's included in this Product?
  final bool? subscriptionRequired,

  /// The number of subscriptions a user can have to this Product at the same time.
  final int? subscriptionsLimit,

  /// Any Terms and Conditions for this Product, which must be accepted by Developers before they can begin the Subscription process.
  final String? terms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': ?apiManagementName,
      'approvalRequired': ?approvalRequired,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'productId': ?productId,
      'published': ?published,
      'resourceGroupName': ?resourceGroupName,
      'subscriptionRequired': ?subscriptionRequired,
      'subscriptionsLimit': ?subscriptionsLimit,
      'terms': ?terms,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeOptional(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      approvalRequired: pulumi.decodeOptional(
        map['approvalRequired'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      productId: pulumi.decodeOptional(map['productId'], pulumi.decodeString),
      published: pulumi.decodeOptional(map['published'], pulumi.decodeBool),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subscriptionRequired: pulumi.decodeOptional(
        map['subscriptionRequired'],
        pulumi.decodeBool,
      ),
      subscriptionsLimit: pulumi.decodeOptional(
        map['subscriptionsLimit'],
        pulumi.decodeInt,
      ),
      terms: pulumi.decodeOptional(map['terms'], pulumi.decodeString),
    );
  }
}
