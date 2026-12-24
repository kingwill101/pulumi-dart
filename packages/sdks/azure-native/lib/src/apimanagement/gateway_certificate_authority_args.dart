// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_gateway_certificate_authority_args_doc}
/// The set of arguments for GatewayCertificateAuthority.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_gateway_certificate_authority_args_doc}
class const GatewayCertificateAuthorityArgs({
  /// Identifier of the certificate entity. Must be unique in the current API Management service instance.
  final pulumi.Input<String?>? certificateId,

  /// Gateway entity identifier. Must be unique in the current API Management service instance. Must not have value 'managed'
  required final pulumi.Input<String> gatewayId,

  /// Determines whether certificate authority is trusted.
  final pulumi.Input<bool?>? isTrusted,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateId': ?certificateId,
      'gatewayId': gatewayId,
      'isTrusted': ?isTrusted,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateId: pulumi.decodeOptionalInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      gatewayId: pulumi.decodeInput(map['gatewayId'], pulumi.decodeString),
      isTrusted: pulumi.decodeOptionalInput(
        map['isTrusted'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
    );
  }
}
