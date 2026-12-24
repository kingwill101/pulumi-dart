// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_marketplace_get_private_store_collection_args_doc}
/// Arguments for getPrivateStoreCollection.
/// {@endtemplate}
/// {@macro pulumi_marketplace_get_private_store_collection_args_doc}
class const GetPrivateStoreCollectionArgs({
  /// The collection ID
  required final pulumi.Input<String> collectionId,

  /// The store ID - must use the tenant ID
  required final pulumi.Input<String> privateStoreId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionId': collectionId,
      'privateStoreId': privateStoreId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionId: pulumi.decodeInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      privateStoreId: pulumi.decodeInput(
        map['privateStoreId'],
        pulumi.decodeString,
      ),
    );
  }
}
