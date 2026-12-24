// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_storage_account_static_website_args_doc}
/// The set of arguments for StorageAccountStaticWebsite.
/// {@endtemplate}
/// {@macro pulumi_storage_storage_account_static_website_args_doc}
class const StorageAccountStaticWebsiteArgs({
  /// The name of the storage account within the specified resource group.
  required final pulumi.Input<String> accountName,

  /// The absolute path to a custom webpage that should be used when a request is made which does not correspond to an existing file.
  final pulumi.Input<String?>? error404Document,

  /// The webpage that Azure Storage serves for requests to the root of a website or any sub-folder. For example, 'index.html'. The value is case-sensitive.
  final pulumi.Input<String?>? indexDocument,

  /// The name of the resource group within the user's subscription. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'error404Document': ?error404Document,
      'indexDocument': ?indexDocument,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      error404Document: pulumi.decodeOptionalInput(
        map['error404Document'],
        pulumi.decodeString,
      ),
      indexDocument: pulumi.decodeOptionalInput(
        map['indexDocument'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
