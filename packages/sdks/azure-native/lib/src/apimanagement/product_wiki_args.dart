// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'wiki_documentation_contract.dart';

/// {@template pulumi_apimanagement_product_wiki_args_doc}
/// The set of arguments for ProductWiki.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_product_wiki_args_doc}
class const ProductWikiArgs({
  /// Collection wiki documents included into this wiki.
  final pulumi.Input<List<WikiDocumentationContract>?>? documents,

  /// Product identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> productId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'documents':
          ?pulumi.Input.mapOptionalInputValue<
            List<WikiDocumentationContract>,
            List<Map<String, dynamic>>
          >(
            documents,
            (value) =>
                pulumi.Input.encodeList<
                  WikiDocumentationContract,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'productId': productId,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      documents: pulumi.decodeOptionalInput(
        map['documents'],
        (value) =>
            pulumi.decodeObjectList(value, WikiDocumentationContract.fromMap),
      ),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
