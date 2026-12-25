import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_domain/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteDomainRecordDataStack extends pulumi.Stack {
  AppwriteDomainRecordDataStack() {
    final example = appwrite.getDomainOutput(
      appwrite.GetDomainArgs(domain: "example.com".output()),
    );

    final www = appwrite.DomainRecord(
      'www',
      args: appwrite.DomainRecordArgs(
        domainId: example.apply((r) => r.id),
        type: "CNAME".output(),
        name: "www".output(),
        value: "example.appwrite.network".output(),
      ),
    );

    registerOutputs(<String, Object?>{'wwwId': www.domainId});
  }
}
