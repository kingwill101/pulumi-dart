import 'dart:convert';

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_documentsdb_document/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteDocumentsdbDocumentStack extends pulumi.Stack {
  AppwriteDocumentsdbDocumentStack() {
    final main = appwrite.Documentsdb(
      'main',
      args: appwrite.DocumentsdbArgs(name: "main".output()),
    );

    final settings = appwrite.DocumentsdbCollection(
      'settings',
      args: appwrite.DocumentsdbCollectionArgs(
        databaseId: main.documentsdbId,
        name: "Settings".output(),
      ),
    );

    final defaults = appwrite.DocumentsdbDocument(
      'defaults',
      args: appwrite.DocumentsdbDocumentArgs(
        databaseId: main.documentsdbId,
        collectionId: settings.documentsdbCollectionId,
        documentsdbDocumentId: "defaults".output(),
        data: jsonEncode({
          "theme": "dark",
          "locale": "en-GB",
          "max_uploads": 25,
        }).output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.documentsdbId,
      'settingsId': settings.documentsdbCollectionId,
      'defaultsId': defaults.documentsdbDocumentId,
    });
  }
}
