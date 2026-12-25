import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_vectorsdb_collection/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteVectorsdbCollectionStack extends pulumi.Stack {
  AppwriteVectorsdbCollectionStack() {
    final main = appwrite.Vectorsdb(
      'main',
      args: appwrite.VectorsdbArgs(name: "embeddings".output()),
    );

    final articles = appwrite.VectorsdbCollection(
      'articles',
      args: appwrite.VectorsdbCollectionArgs(
        databaseId: main.vectorsdbId,
        vectorsdbCollectionId: "article-embeddings".output(),
        name: "Article embeddings".output(),
        dimension: 1536.output(),
        permissions: ["read(\"any\")"].output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.vectorsdbId,
      'articlesId': articles.vectorsdbCollectionId,
    });
  }
}
