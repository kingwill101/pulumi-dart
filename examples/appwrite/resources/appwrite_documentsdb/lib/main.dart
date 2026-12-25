import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_documentsdb/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteDocumentsdbStack extends pulumi.Stack {
  AppwriteDocumentsdbStack() {
    final main = appwrite.Documentsdb(
      'main',
      args: appwrite.DocumentsdbArgs(name: "main".output()),
    );

    final available = appwrite.getDocumentsdbSpecificationsOutput(
      appwrite.GetDocumentsdbSpecificationsArgs(),
    );

    final production = appwrite.Documentsdb(
      'production',
      args: appwrite.DocumentsdbArgs(
        name: "production".output(),
        specification: available.apply((r) async {
          for (final s in r.specifications!) {
            if (await s.enabled.toOutput().getValue()) {
              return s.slug.toOutput().getValue();
            }
          }
          throw StateError('No enabled DocumentsDB specification found.');
        }),
        replicas: 1.output(),
        syncMode: "sync".output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.documentsdbId,
      'productionId': production.documentsdbId,
    });
  }
}
