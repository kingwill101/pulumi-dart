// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudngfw_certificate_object_local_rulestack_args_doc}
/// The set of arguments for CertificateObjectLocalRulestack.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_certificate_object_local_rulestack_args_doc}
class const CertificateObjectLocalRulestackArgs({
  /// comment for this object
  final pulumi.Input<String?>? auditComment,

  /// use certificate self signed
  required final pulumi.Input<dynamic> certificateSelfSigned,

  /// Resource Id of certificate signer, to be populated only when certificateSelfSigned is false
  final pulumi.Input<String?>? certificateSignerResourceId,

  /// user description for this object
  final pulumi.Input<String?>? description,

  /// LocalRulestack resource name
  required final pulumi.Input<String> localRulestackName,

  /// certificate name
  final pulumi.Input<String?>? name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auditComment': ?auditComment,
      'certificateSelfSigned': certificateSelfSigned,
      'certificateSignerResourceId': ?certificateSignerResourceId,
      'description': ?description,
      'localRulestackName': localRulestackName,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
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
      localRulestackName: pulumi.decodeInput(
        map['localRulestackName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
