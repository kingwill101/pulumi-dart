import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_proxy_rule/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteProxyRuleStack extends pulumi.Stack {
  AppwriteProxyRuleStack() {
    final example = appwrite.Site(
      'example',
      args: appwrite.SiteArgs(
        name: "example-site".output(),
        framework: "other".output(),
        buildRuntime: "node-22".output(),
      ),
    );

    final exampleProxyRule = appwrite.ProxyRule(
      'example',
      args: appwrite.ProxyRuleArgs(
        domain: "www.example.com".output(),
        type: "site".output(),
        resourceId: example.siteId,
      ),
    );

    final api = appwrite.ProxyRule(
      'api',
      args: appwrite.ProxyRuleArgs(
        domain: "api.example.com".output(),
        type: "api".output(),
      ),
    );

    final apex = appwrite.ProxyRule(
      'apex',
      args: appwrite.ProxyRuleArgs(
        domain: "example.com".output(),
        type: "redirect".output(),
        redirectUrl: "https://www.example.com".output(),
        redirectStatusCode: 301.output(),
        resourceId: example.siteId,
        redirectResourceType: "site".output(),
      ),
    );

    final inboundMail = appwrite.ProxyRule(
      'inbound_mail',
      args: appwrite.ProxyRuleArgs(
        domain: "mail.example.com".output(),
        type: "smtp".output(),
        resourceId: "inbound-mail-function".output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'exampleId': example.siteId,
      'exampleProxyRuleId': exampleProxyRule.projectId,
      'apiId': api.projectId,
      'apexId': apex.projectId,
      'inboundMailId': inboundMail.projectId,
    });
  }
}
