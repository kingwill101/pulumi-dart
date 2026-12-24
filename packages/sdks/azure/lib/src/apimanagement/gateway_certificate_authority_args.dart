// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_gateway_certificate_authority_gateway_certificate_authority_args_doc}
/// The set of arguments for GatewayCertificateAuthority.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_gateway_certificate_authority_gateway_certificate_authority_args_doc}
class const GatewayCertificateAuthorityArgs({
  /// The ID of the API Management Service. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementId,

  /// The name of the API Management Certificate. Changing this forces a new resource to be created.
  required final pulumi.Input<String> certificateName,

  /// The name of the API Management Gateway. Changing this forces a new resource to be created.
  required final pulumi.Input<String> gatewayName,

  /// Whether the API Management Gateway Certificate Authority is trusted.
  final pulumi.Input<bool?>? isTrusted,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementId': apiManagementId,
      'certificateName': certificateName,
      'gatewayName': gatewayName,
      'isTrusted': ?isTrusted,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementId: pulumi.decodeInput(
        map['apiManagementId'],
        pulumi.decodeString,
      ),
      certificateName: pulumi.decodeInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      gatewayName: pulumi.decodeInput(map['gatewayName'], pulumi.decodeString),
      isTrusted: pulumi.decodeOptionalInput(
        map['isTrusted'],
        pulumi.decodeBool,
      ),
    );
  }
}
