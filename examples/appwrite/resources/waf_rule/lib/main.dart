import 'dart:convert';

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_waf_rule/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteWafRuleStack extends pulumi.Stack {
  AppwriteWafRuleStack() {
    final config = pulumi.Config('appwrite');

    final office = appwrite.WafRule(
      'office',
      args: appwrite.WafRuleArgs(
        type: "bypass".output(),
        name: "Office network".output(),
        priority: (-100).output(),
        conditions: pulumi.Output.all([
          jsonEncode({
            "method": "equal",
            "attribute": "ip",
            "values": ["198.51.100.0/24"],
          }).output(),
        ]).apply((values) => values),
      ),
    );

    final blockScrapers = appwrite.WafRule(
      'block_scrapers',
      args: appwrite.WafRuleArgs(
        wafRuleId: "block-scrapers".output(),
        type: "deny".output(),
        name: "Block scrapers".output(),
        description: "Known scraper user agents".output(),
        conditions: pulumi.Output.all([
          jsonEncode({
            "method": "contains",
            "attribute": "userAgent",
            "values": ["python-requests", "scrapy"],
          }).output(),
        ]).apply((values) => values),
      ),
    );

    final signInLimit = appwrite.WafRule(
      'sign_in_limit',
      args: appwrite.WafRuleArgs(
        type: "rateLimit".output(),
        name: "Sign-in attempts".output(),
        limit: 10.output(),
        interval: 60.output(),
        strategy: "slidingWindow".output(),
        conditions: pulumi.Output.all([
          jsonEncode({
            "method": "equal",
            "attribute": "method",
            "values": ["POST"],
          }).output(),
          jsonEncode({
            "method": "or",
            "values": [
              {
                "method": "startsWith",
                "attribute": "path",
                "values": ["/v1/account/sessions"],
              }.output(),
              {
                "method": "startsWith",
                "attribute": "path",
                "values": ["/v1/account/tokens"],
              }.output(),
            ],
          }).output(),
        ]).apply((values) => values),
      ),
    );

    final challengeOutsideEu = appwrite.WafRule(
      'challenge_outside_eu',
      args: appwrite.WafRuleArgs(
        type: "challenge".output(),
        name: "Challenge traffic from outside Europe".output(),
        difficulty: 2.output(),
        conditions: pulumi.Output.all([
          jsonEncode({
            "method": "notEqual",
            "attribute": "continent",
            "values": ["EU"],
          }).output(),
        ]).apply((values) => values),
      ),
    );

    final stagingPassword = appwrite.WafRule(
      'staging_password',
      args: appwrite.WafRuleArgs(
        type: "challenge".output(),
        name: "Staging password".output(),
        resourceType: "sites".output(),
        resourceId: "staging-site".output(),
        challengeType: "password".output(),
        passwordWo: config.require('stagingPassword').output(),
        passwordWoVersion: 1.output(),
        attempts: 5.output(),
        attemptsInterval: 600.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'officeId': office.wafRuleId,
      'blockScrapersId': blockScrapers.wafRuleId,
      'signInLimitId': signInLimit.wafRuleId,
      'challengeOutsideEuId': challengeOutsideEu.wafRuleId,
      'stagingPasswordId': stagingPassword.wafRuleId,
    });
  }
}
