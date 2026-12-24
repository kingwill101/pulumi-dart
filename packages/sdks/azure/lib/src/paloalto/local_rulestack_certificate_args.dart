// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_paloalto_local_rulestack_certificate_local_rulestack_certificate_args_doc}
/// The set of arguments for LocalRulestackCertificate.
/// {@endtemplate}
/// {@macro pulumi_paloalto_local_rulestack_certificate_local_rulestack_certificate_args_doc}
class const LocalRulestackCertificateArgs({
  /// The comment for Audit purposes.
  final pulumi.Input<String?>? auditComment,

  /// The description for the Certificate.
  final pulumi.Input<String?>? description,

  /// The `versionlesId` of the Key Vault Certificate to use. Changing this forces a new Palo Alto Networks Rulestack Certificate to be created.
  final pulumi.Input<String?>? keyVaultCertificateId,

  /// The name which should be used for this Palo Alto Networks Rulestack Certificate.
  final pulumi.Input<String?>? name,

  /// The ID of the TODO. Changing this forces a new Palo Alto Networks Rulestack Certificate to be created.
  required final pulumi.Input<String> rulestackId,

  /// Should a Self Signed Certificate be used. Defaults to `false`. Changing this forces a new Palo Alto Networks Rulestack Certificate to be created.
  ///
  /// &gt; **Note:** One and only one of `selfSigned` or `keyVaultCertificateId` must be specified.
  final pulumi.Input<bool?>? selfSigned,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditComment': ?auditComment,
      'description': ?description,
      'keyVaultCertificateId': ?keyVaultCertificateId,
      'name': ?name,
      'rulestackId': rulestackId,
      'selfSigned': ?selfSigned,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditComment: pulumi.decodeOptionalInput(
        map['auditComment'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      keyVaultCertificateId: pulumi.decodeOptionalInput(
        map['keyVaultCertificateId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      rulestackId: pulumi.decodeInput(map['rulestackId'], pulumi.decodeString),
      selfSigned: pulumi.decodeOptionalInput(
        map['selfSigned'],
        pulumi.decodeBool,
      ),
    );
  }
}
