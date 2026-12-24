// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_keystores_aliases_pkcs12_keystores_aliases_pkcs12_args_doc}
/// The set of arguments for KeystoresAliasesPkcs12.
/// {@endtemplate}
/// {@macro pulumi_apigee_keystores_aliases_pkcs12_keystores_aliases_pkcs12_args_doc}
class const KeystoresAliasesPkcs12Args({
  /// Alias Name
  required final pulumi.Input<String> alias,

  /// (Optional) Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  ///
  /// - - -
  final pulumi.Input<String?>? deletionPolicy,

  /// Environment associated with the alias
  required final pulumi.Input<String> environment,

  /// PKCS12 file content
  required final pulumi.Input<String> file,

  /// Hash of the pkcs file
  required final pulumi.Input<String> filehash,

  /// Keystore Name
  required final pulumi.Input<String> keystore,

  /// Organization ID associated with the alias, without organization/ prefix
  required final pulumi.Input<String> orgId,

  /// Password for the PKCS12 file if it's encrypted
  final pulumi.Input<String?>? password,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alias': alias,
      'deletionPolicy': ?deletionPolicy,
      'environment': environment,
      'file': file,
      'filehash': filehash,
      'keystore': keystore,
      'orgId': orgId,
      'password': ?password,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alias: pulumi.decodeInput(map['alias'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeInput(map['environment'], pulumi.decodeString),
      file: pulumi.decodeInput(map['file'], pulumi.decodeString),
      filehash: pulumi.decodeInput(map['filehash'], pulumi.decodeString),
      keystore: pulumi.decodeInput(map['keystore'], pulumi.decodeString),
      orgId: pulumi.decodeInput(map['orgId'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
    );
  }
}
