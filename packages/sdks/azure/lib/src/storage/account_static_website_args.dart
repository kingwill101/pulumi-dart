// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_account_static_website_account_static_website_args_doc}
/// The set of arguments for AccountStaticWebsite.
/// {@endtemplate}
/// {@macro pulumi_storage_account_static_website_account_static_website_args_doc}
class const AccountStaticWebsiteArgs({
  /// The absolute path to a custom webpage that should be used when a request is made which does not correspond to an existing file.
  final pulumi.Input<String?>? error404Document,

  /// The webpage that Azure Storage serves for requests to the root of a website or any subfolder. For example, index.html.
  final pulumi.Input<String?>? indexDocument,

  /// The ID of the Storage Account to set Static Website on. Changing this forces a new resource to be created.
  required final pulumi.Input<String> storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'error404Document': ?error404Document,
      'indexDocument': ?indexDocument,
      'storageAccountId': storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      error404Document: pulumi.decodeOptionalInput(
        map['error404Document'],
        pulumi.decodeString,
      ),
      indexDocument: pulumi.decodeOptionalInput(
        map['indexDocument'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
