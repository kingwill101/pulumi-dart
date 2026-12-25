import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_postgresql_specifications/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`, including its `locals` block:
/// provision on the smallest specification the plan allows (lowest memory,
/// then slug), filtered to enabled specifications.
class AppwritePostgresqlSpecificationsDataStack extends pulumi.Stack {
  AppwritePostgresqlSpecificationsDataStack() {
    final available = appwrite.getPostgresqlSpecificationsOutput(
      appwrite.GetPostgresqlSpecificationsArgs(),
    );

    final smallest = available.apply<String>((r) async {
      final enabled = <appwrite.GetPostgresqlSpecificationsSpecification>[];
      for (final s in r.specifications!) {
        if (await s.enabled.toOutput().getValue()) {
          enabled.add(s);
        }
      }
      final memories = await pulumi.Output.all<int>(
        enabled.map((s) => s.memory.toOutput()).toList(),
      ).getValue();
      final slugs = await pulumi.Output.all<String>(
        enabled.map((s) => s.slug.toOutput()).toList(),
      ).getValue();
      final order = List<int>.generate(enabled.length, (i) => i)
        ..sort((a, b) {
          final byMemory = memories[a].compareTo(memories[b]);
          return byMemory != 0 ? byMemory : slugs[a].compareTo(slugs[b]);
        });
      return slugs[order.first];
    });

    final main = appwrite.PostgresqlDatabase(
      'main',
      args: appwrite.PostgresqlDatabaseArgs(
        name: "main".output(),
        specification: smallest,
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.postgresqlDatabaseId,
      'specifications': available.apply((r) => r.specifications),
      'smallestSpecification': smallest,
    });
  }
}
