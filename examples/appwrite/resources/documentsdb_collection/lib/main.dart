import 'dart:convert';

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_documentsdb_collection/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteDocumentsdbCollectionStack extends pulumi.Stack {
  AppwriteDocumentsdbCollectionStack() {
    final main = appwrite.Documentsdb(
      'main',
      args: appwrite.DocumentsdbArgs(name: "main".output()),
    );

    final articles = appwrite.DocumentsdbCollection(
      'articles',
      args: appwrite.DocumentsdbCollectionArgs(
        databaseId: main.documentsdbId,
        documentsdbCollectionId: "articles".output(),
        name: "Articles".output(),
        permissions: ["read(\"any\")", "create(\"users\")"].output(),
        documentSecurity: true.output(),
        attributes: jsonEncode([
          {
            "key": "slug",
            "type": "string",
            "size": 255,
            "required": true,
          }.output(),
          {
            "key": "published_at",
            "type": "datetime",
            "required": false,
          }.output(),
        ]).output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.documentsdbId,
      'articlesId': articles.documentsdbCollectionId,
    });
  }
}
