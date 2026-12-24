// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudngfw_certificate_object_global_rulestack_args_doc}
/// The set of arguments for CertificateObjectGlobalRulestack.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_certificate_object_global_rulestack_args_doc}
class const CertificateObjectGlobalRulestackArgs({
  /// comment for this object
  final pulumi.Input<String?>? auditComment,

  /// use certificate self signed
  required final pulumi.Input<dynamic> certificateSelfSigned,

  /// Resource Id of certificate signer, to be populated only when certificateSelfSigned is false
  final pulumi.Input<String?>? certificateSignerResourceId,

  /// user description for this object
  final pulumi.Input<String?>? description,

  /// GlobalRulestack resource name
  required final pulumi.Input<String> globalRulestackName,

  /// certificate name
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditComment': ?auditComment,
      'certificateSelfSigned': certificateSelfSigned,
      'certificateSignerResourceId': ?certificateSignerResourceId,
      'description': ?description,
      'globalRulestackName': globalRulestackName,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auditComment: pulumi.decodeOptionalInput(
        map['auditComment'],
        pulumi.decodeString,
      ),
      certificateSelfSigned: pulumi.decodeInput(
        map['certificateSelfSigned'],
        (value) => value,
      ),
      certificateSignerResourceId: pulumi.decodeOptionalInput(
        map['certificateSignerResourceId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      globalRulestackName: pulumi.decodeInput(
        map['globalRulestackName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
