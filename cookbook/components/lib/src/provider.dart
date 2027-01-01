import 'package:pulumi/pulumi.dart' as pulumi;

enum CookbookProvider { aws, gcp }

CookbookProvider cookbookProvider(pulumi.Config config) {
  final value = (config.get('provider') ?? 'gcp').trim().toLowerCase();
  return switch (value) {
    'aws' => CookbookProvider.aws,
    'gcp' => CookbookProvider.gcp,
    _ => throw ArgumentError.value(
      value,
      'provider',
      'Expected either "aws" or "gcp".',
    ),
  };
}
