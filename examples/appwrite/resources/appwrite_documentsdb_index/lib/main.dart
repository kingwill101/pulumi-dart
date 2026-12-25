import 'dart:convert';

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_documentsdb_index/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteDocumentsdbIndexStack extends pulumi.Stack {
  AppwriteDocumentsdbIndexStack() {
    final main = appwrite.Documentsdb(
      'main',
      args: appwrite.DocumentsdbArgs(name: "main".output()),
    );

    final articles = appwrite.DocumentsdbCollection(
      'articles',
      args: appwrite.DocumentsdbCollectionArgs(
        databaseId: main.documentsdbId,
        name: "Articles".output(),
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

    final bySlug = appwrite.DocumentsdbIndex(
      'by_slug',
      args: appwrite.DocumentsdbIndexArgs(
        databaseId: main.documentsdbId,
        collectionId: articles.documentsdbCollectionId,
        key: "by_slug".output(),
        type: "unique".output(),
        attributes: ["slug"].output(),
      ),
    );

    final byPublished = appwrite.DocumentsdbIndex(
      'by_published',
      args: appwrite.DocumentsdbIndexArgs(
        databaseId: main.documentsdbId,
        collectionId: articles.documentsdbCollectionId,
        key: "by_published".output(),
        type: "key".output(),
        attributes: ["published_at"].output(),
        orders: ["DESC"].output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.documentsdbId,
      'articlesId': articles.documentsdbCollectionId,
      'bySlugId': bySlug.projectId,
      'byPublishedId': byPublished.projectId,
    });
  }
}
