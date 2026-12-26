import 'dart:convert';

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_auth_user/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteAuthUserStack extends pulumi.Stack {
  AppwriteAuthUserStack() {
    final config = pulumi.Config('appwrite');

    final john = appwrite.AuthUser(
      'john',
      args: appwrite.AuthUserArgs(
        name: "john doe".output(),
        email: "john@example.com".output(),
        password: config.require('userPassword').output(),
      ),
    );

    final admin = appwrite.AuthUser(
      'admin',
      args: appwrite.AuthUserArgs(
        name: "admin".output(),
        email: "admin@example.com".output(),
        password: config.require('adminPassword').output(),
        labels: ["admin", "staff"].output(),
      ),
    );

    final jane = appwrite.AuthUser(
      'jane',
      args: appwrite.AuthUserArgs(
        name: "jane doe".output(),
        email: "jane@example.com".output(),
        password: config.require('userPassword').output(),
        prefs: jsonEncode({"theme": "dark", "newsletter": true}).output(),
        mfa: true.output(),
      ),
    );

    final migrated = appwrite.AuthUser(
      'migrated',
      args: appwrite.AuthUserArgs(
        name: "migrated user".output(),
        email: "migrated@example.com".output(),
        passwordHash: appwrite.AuthUserPasswordHash(
          algorithm: "bcrypt".output(),
          hash: config.require('migratedPasswordHash').output(),
        ).output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'johnId': john.authUserId,
      'adminId': admin.authUserId,
      'janeId': jane.authUserId,
      'migratedId': migrated.authUserId,
    });
  }
}
