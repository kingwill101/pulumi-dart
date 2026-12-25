import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_domain_record/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteDomainRecordStack extends pulumi.Stack {
  AppwriteDomainRecordStack() {
    final config = pulumi.Config('appwrite');

    final www = appwrite.DomainRecord(
      'www',
      args: appwrite.DomainRecordArgs(
        domainId: config.require('exampleId').output(),
        type: "A".output(),
        name: "www".output(),
        value: "203.0.113.10".output(),
        ttl: 300.output(),
      ),
    );

    final mail = appwrite.DomainRecord(
      'mail',
      args: appwrite.DomainRecordArgs(
        domainId: config.require('exampleId').output(),
        type: "MX".output(),
        name: "@".output(),
        value: "mx1.mail.example.net".output(),
        priority: 10.output(),
      ),
    );

    final sip = appwrite.DomainRecord(
      'sip',
      args: appwrite.DomainRecordArgs(
        domainId: config.require('exampleId').output(),
        type: "SRV".output(),
        name: "_sip._tcp".output(),
        value: "sip.example.net".output(),
        priority: 10.output(),
        weight: 5.output(),
        port: 5060.output(),
      ),
    );

    final spf = appwrite.DomainRecord(
      'spf',
      args: appwrite.DomainRecordArgs(
        domainId: config.require('exampleId').output(),
        type: "TXT".output(),
        name: "@".output(),
        value: "v=spf1 include:mail.example.net -all".output(),
        comment: "Mail provider SPF".output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'wwwId': www.domainId,
      'mailId': mail.domainId,
      'sipId': sip.domainId,
      'spfId': spf.domainId,
    });
  }
}
