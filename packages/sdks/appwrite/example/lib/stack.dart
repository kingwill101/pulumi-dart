import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_appwrite/index.dart' as pulumi_appwrite_index;

class AppwriteStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  AppwriteStack() {
    final projectResource = pulumi_appwrite_index.Project(
      'project',
      args: .new(
        projectId: .input('example-project'),
        name: .input('Example Project'),
        region: .input('fra'),
      ),
    );
    final main = pulumi_appwrite_index.Documentsdb(
      'main',
      args: .new(
        name: .input('main'),
        projectId: .input(
          pulumi
              .output(projectResource.projectId)
              .apply<String?>(
                (value) => value == null ? null : (value).toString(),
              ),
        ),
      ),
    );
    final articles = pulumi_appwrite_index.DocumentsdbCollection(
      'articles',
      args: .new(
        databaseId: .input(
          pulumi
              .output(main.documentsdbId)
              .apply<String>((value) => (value).toString()),
        ),
        documentsdbCollectionId: .input('articles'),
        name: .input('Articles'),
        projectId: .input(
          pulumi
              .output(projectResource.projectId)
              .apply<String?>(
                (value) => value == null ? null : (value).toString(),
              ),
        ),
        documentSecurity: .input(true),
      ),
    );

    _outputProperties = [
      pulumi.OutputProperty(
        'projectId',
        pulumi
            .output(projectResource.projectId)
            .apply<Object?>((value) => value),
      ),
      pulumi.OutputProperty(
        'databaseId',
        pulumi.output(main.documentsdbId).apply<Object?>((value) => value),
      ),
      pulumi.OutputProperty(
        'collectionId',
        pulumi
            .output(articles.documentsdbCollectionId)
            .apply<Object?>((value) => value),
      ),
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}
