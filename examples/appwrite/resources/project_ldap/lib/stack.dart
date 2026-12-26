import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_project_ldap/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteProjectLdapStack extends pulumi.Stack {
  AppwriteProjectLdapStack() {
    final config = pulumi.Config('appwrite');

    final example = appwrite.ProjectLdap(
      'example',
      args: appwrite.ProjectLdapArgs(
        hosts: ["ldap1.example.com", "ldap2.example.com"].output(),
        baseDn: "ou=people,dc=example,dc=com".output(),
        bindDn: "cn=appwrite,ou=services,dc=example,dc=com".output(),
        bindPasswordWo: config.require('ldapBindPassword').output(),
        bindPasswordWoVersion: 1.output(),
        userFilter: "(sAMAccountName={username})".output(),
        idAttribute: "objectGUID".output(),
        requiredGroupDn: "cn=staff,ou=groups,dc=example,dc=com".output(),
      ),
    );

    registerOutputs(<String, Object?>{'exampleId': example.projectId});
  }
}
