import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_domain_nameservers/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteDomainNameserversStack extends pulumi.Stack {
  AppwriteDomainNameserversStack() {
    final registered = appwrite.getDomainOutput(
      appwrite.GetDomainArgs(domain: "example.com".output()),
    );

    final example = appwrite.DomainNameservers(
      'example',
      args: appwrite.DomainNameserversArgs(
        domainId: registered.apply((r) => r.id),
        nameservers: ["ns1.dns.example.net", "ns2.dns.example.net"].output(),
      ),
    );

    registerOutputs(<String, Object?>{'exampleId': example.domainId});
  }
}
