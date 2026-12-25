import 'dart:convert';

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_vectorsdb_document/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteVectorsdbDocumentStack extends pulumi.Stack {
  AppwriteVectorsdbDocumentStack() {
    final main = appwrite.Vectorsdb(
      'main',
      args: appwrite.VectorsdbArgs(name: "embeddings".output()),
    );

    final articles = appwrite.VectorsdbCollection(
      'articles',
      args: appwrite.VectorsdbCollectionArgs(
        databaseId: main.vectorsdbId,
        name: "Article embeddings".output(),
        dimension: 4.output(),
      ),
    );

    final seed = appwrite.VectorsdbDocument(
      'seed',
      args: appwrite.VectorsdbDocumentArgs(
        databaseId: main.vectorsdbId,
        collectionId: articles.vectorsdbCollectionId,
        vectorsdbDocumentId: "seed".output(),
        data: jsonEncode({
          "embedding": [0.1, 0.2, 0.3, 0.4],
          "source_id": "article-1",
        }).output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.vectorsdbId,
      'articlesId': articles.vectorsdbCollectionId,
      'seedId': seed.vectorsdbDocumentId,
    });
  }
}
