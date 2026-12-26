import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_domain_nameservers_verification/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteDomainRecordStack extends pulumi.Stack {
  AppwriteDomainRecordStack() {
    final example = appwrite.Domain(
      'example',
      args: appwrite.DomainArgs(domain: "example.com".output()),
    );

    final exampleDomainNameserversVerification =
        appwrite.DomainNameserversVerification(
          'example',
          args: appwrite.DomainNameserversVerificationArgs(
            domainId: example.organizationId,
            timeouts: appwrite.DomainNameserversVerificationTimeouts(
              create: "2h".output(),
            ).output(),
          ),
        );

    final www = appwrite.DomainRecord(
      'www',
      args: appwrite.DomainRecordArgs(
        domainId: exampleDomainNameserversVerification.domainId,
        type: "CNAME".output(),
        name: "www".output(),
        value: "example.appwrite.network".output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'exampleId': example.organizationId,
      'exampleDomainNameserversVerificationId':
          exampleDomainNameserversVerification.domainId,
      'wwwId': www.domainId,
    });
  }
}
