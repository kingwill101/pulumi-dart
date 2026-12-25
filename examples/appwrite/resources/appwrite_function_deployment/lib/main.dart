import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_function_deployment/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteFunctionDeploymentStack extends pulumi.Stack {
  AppwriteFunctionDeploymentStack() {
    final config = pulumi.Config('appwrite');

    final fromCode = appwrite.FunctionDeployment(
      'from_code',
      args: appwrite.FunctionDeploymentArgs(
        functionId: config.require('exampleId').output(),
        sourceType: "code".output(),
        codePath: "dist/function.tar.gz".output(),
        codeHash: sha256
            .convert(File("dist/function.tar.gz").readAsBytesSync())
            .toString()
            .output(),
        entrypoint: "index.js".output(),
        commands: "npm install".output(),
        activate: true.output(),
      ),
    );

    final fromTemplate = appwrite.FunctionDeployment(
      'from_template',
      args: appwrite.FunctionDeploymentArgs(
        functionId: config.require('exampleId').output(),
        sourceType: "template".output(),
        repository: "starter-template".output(),
        owner: "appwrite".output(),
        rootDirectory: "node".output(),
        type: "branch".output(),
        reference: "main".output(),
        activate: true.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'fromCodeId': fromCode.projectId,
      'fromTemplateId': fromTemplate.projectId,
    });
  }
}
