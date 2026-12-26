import 'dart:io';

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_project_oauth_provider/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteProjectOauthProviderStack extends pulumi.Stack {
  AppwriteProjectOauthProviderStack() {
    final config = pulumi.Config('appwrite');

    final github = appwrite.ProjectOauthProvider(
      'github',
      args: appwrite.ProjectOauthProviderArgs(
        providerId: "github".output(),
        clientId: "Iv1.0123456789abcdef".output(),
        clientSecretWo: config.require('githubClientSecret').output(),
        clientSecretWoVersion: 1.output(),
      ),
    );

    final google = appwrite.ProjectOauthProvider(
      'google',
      args: appwrite.ProjectOauthProviderArgs(
        providerId: "google".output(),
        clientId: "1234567890-abc.apps.googleusercontent.com".output(),
        clientSecretWo: config.require('googleClientSecret').output(),
        clientSecretWoVersion: 1.output(),
        prompts: ["select_account"].output(),
      ),
    );

    final oidc = appwrite.ProjectOauthProvider(
      'oidc',
      args: appwrite.ProjectOauthProviderArgs(
        providerId: "oidc".output(),
        clientId: "appwrite".output(),
        clientSecretWo: config.require('oidcClientSecret').output(),
        clientSecretWoVersion: 1.output(),
        wellKnownUrl:
            "https://login.example.com/.well-known/openid-configuration"
                .output(),
      ),
    );

    final apple = appwrite.ProjectOauthProvider(
      'apple',
      args: appwrite.ProjectOauthProviderArgs(
        providerId: "apple".output(),
        clientId: "com.example.web".output(),
        clientSecretWo: File("AuthKey_P4000000N8.p8")
            .readAsStringSync()
            .output(),
        clientSecretWoVersion: 1.output(),
        keyId: "P4000000N8".output(),
        teamId: "D4000000R6".output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'githubId': github.keyId,
      'googleId': google.keyId,
      'oidcId': oidc.keyId,
      'appleId': apple.keyId,
    });
  }
}
