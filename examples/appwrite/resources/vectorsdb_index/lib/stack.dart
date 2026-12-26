import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_vectorsdb_index/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteVectorsdbIndexStack extends pulumi.Stack {
  AppwriteVectorsdbIndexStack() {
    final main = appwrite.Vectorsdb(
      'main',
      args: appwrite.VectorsdbArgs(name: "embeddings".output()),
    );

    final articles = appwrite.VectorsdbCollection(
      'articles',
      args: appwrite.VectorsdbCollectionArgs(
        databaseId: main.vectorsdbId,
        name: "Article embeddings".output(),
        dimension: 1536.output(),
      ),
    );

    final bySource = appwrite.VectorsdbIndex(
      'by_source',
      args: appwrite.VectorsdbIndexArgs(
        databaseId: main.vectorsdbId,
        collectionId: articles.vectorsdbCollectionId,
        key: "by_source".output(),
        type: "key".output(),
        attributes: ["source_id"].output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.vectorsdbId,
      'articlesId': articles.vectorsdbCollectionId,
      'bySourceId': bySource.projectId,
    });
  }
}
