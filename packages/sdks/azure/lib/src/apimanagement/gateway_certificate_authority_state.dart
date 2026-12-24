// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering GatewayCertificateAuthority resources.
class const GatewayCertificateAuthorityState({
  /// The ID of the API Management Service. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? apiManagementId,

  /// The name of the API Management Certificate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? certificateName,

  /// The name of the API Management Gateway. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? gatewayName,

  /// Whether the API Management Gateway Certificate Authority is trusted.
  final pulumi.Input<bool?>? isTrusted,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementId': ?apiManagementId,
      'certificateName': ?certificateName,
      'gatewayName': ?gatewayName,
      'isTrusted': ?isTrusted,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementId: pulumi.decodeOptionalInput(
        map['apiManagementId'],
        pulumi.decodeString,
      ),
      certificateName: pulumi.decodeOptionalInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      gatewayName: pulumi.decodeOptionalInput(
        map['gatewayName'],
        pulumi.decodeString,
      ),
      isTrusted: pulumi.decodeOptionalInput(
        map['isTrusted'],
        pulumi.decodeBool,
      ),
    );
  }
}
