import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_site_deployment/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteSiteDeploymentStack extends pulumi.Stack {
  AppwriteSiteDeploymentStack() {
    final config = pulumi.Config('appwrite');

    final fromCode = appwrite.SiteDeployment(
      'from_code',
      args: appwrite.SiteDeploymentArgs(
        siteId: config.require('exampleId').output(),
        sourceType: "code".output(),
        codePath: "dist/site.tar.gz".output(),
        codeHash: sha256
            .convert(File("dist/site.tar.gz").readAsBytesSync())
            .toString()
            .output(),
        activate: true.output(),
      ),
    );

    final fromTemplate = appwrite.SiteDeployment(
      'from_template',
      args: appwrite.SiteDeploymentArgs(
        siteId: config.require('exampleId').output(),
        sourceType: "template".output(),
        repository: "starter-template".output(),
        owner: "appwrite".output(),
        rootDirectory: "nextjs".output(),
        type: "branch".output(),
        reference: "main".output(),
        activate: true.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'fromCodeId': fromCode.siteId,
      'fromTemplateId': fromTemplate.siteId,
    });
  }
}
