# pulumi_appwrite

[![pub.dev](https://img.shields.io/pub/v/pulumi_appwrite.svg)](https://pub.dev/packages/pulumi_appwrite)
[![Dart source](https://img.shields.io/badge/Dart-source-0175C2)](https://github.com/kingwill101/pulumi-dart/tree/master/packages/sdks/appwrite)

A Pulumi package for managing Appwrite resources

[Stack example](https://github.com/kingwill101/pulumi-dart/blob/master/packages/sdks/appwrite/example/lib/stack.dart) · [Dart API](https://pub.dev/documentation/pulumi_appwrite/latest/) · [Upstream provider](https://github.com/kingwill101/pulumi-appwrite)

## Installation

Start with the [Pulumi Dart quickstart](https://github.com/kingwill101/pulumi-dart#quickstart)
to install the CLI and Dart language host.

For the published SDK, run this in your Pulumi Dart project.

~~~sh
dart pub add pulumi pulumi_appwrite
~~~

## Example

This program matches the SDK source linked above. For a published version,
check its Dart API for available arguments and outputs.

<!-- example:start -->
Set the endpoint, apiKey, and organizationId stack configuration keys before previewing.

~~~dart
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
~~~
<!-- example:end -->

## Configuration

The provider is configured through stack config. Set these values before
previewing (the API key should be stored as a secret):

~~~sh
pulumi config set appwrite:endpoint https://cloud.appwrite.io/v1
pulumi config set appwrite:organizationId <organization-id>
pulumi config set --secret appwrite:apiKey <api-key>
~~~

Resources use the default provider built from this configuration. When a
program needs a non-default instance (for example, a second Appwrite
cloud), create an explicit provider and pass it via custom resource
options:

~~~dart
import 'package:pulumi_appwrite/providers.dart' as appwrite_providers;

final config = pulumi.Config('appwrite');
final provider = appwrite_providers.ProviderProvider(
  'appwrite',
  args: appwrite_providers.ProviderArgs(
    endpoint: config.require('endpoint').output(),
    apiKey: config.require('apiKey').output(),
    organizationId: config.require('organizationId').output(),
  ),
);
// then: options: pulumi.CustomResourceOptions(provider: provider)
~~~

## Usage

The example above is converter-generated; the same program written
idiomatically passes outputs between resources directly:

~~~dart
import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

class AppwriteStack extends pulumi.Stack {
  AppwriteStack() {
    final project = appwrite.Project(
      'project',
      args: .new(
        projectId: .input('example-project'),
        name: .input('Example Project'),
        region: .input('fra'),
      ),
    );
    final database = appwrite.Documentsdb(
      'main',
      args: .new(name: .input('main'), projectId: project.projectId),
    );
    final articles = appwrite.DocumentsdbCollection(
      'articles',
      args: .new(
        databaseId: database.documentsdbId,
        documentsdbCollectionId: .input('articles'),
        name: .input('Articles'),
        projectId: project.projectId,
        documentSecurity: .input(true),
      ),
    );

    registerOutputs({
      'projectId': project.projectId,
      'databaseId': database.documentsdbId,
      'collectionId': articles.documentsdbCollectionId,
    });
  }
}
~~~

Outputs from each resource feed the next resource's inputs, so Pulumi
orders creation correctly and propagates IDs automatically. For complete
programs covering every resource and data source, see the
[Appwrite examples](https://github.com/kingwill101/pulumi-dart/tree/master/examples/appwrite)
ported in this repository.

## Preview the stack

Run these commands from the SDK directory containing Pulumi.yaml after
configuring the provider. Use an existing stack or create one with
`pulumi stack init dev`.

~~~sh
dart pub get
pulumi preview
~~~

Review the plan before running `pulumi up`. Deployed resources can incur
charges. Use `pulumi destroy` to remove the resources when finished.

## Use the SDK from Git

This SDK is generated from the upstream Pulumi provider schema. To use
the source version, merge these entries into your project’s pubspec.yaml.
The override keeps the SDK and your stack on the same runtime source.

~~~yaml
dependencies:
  pulumi: any
  pulumi_appwrite:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/sdks/appwrite
      ref: master
dependency_overrides:
  pulumi:
    git:
      url: https://github.com/kingwill101/pulumi-dart.git
      path: packages/pulumi-dart
      ref: master
~~~
