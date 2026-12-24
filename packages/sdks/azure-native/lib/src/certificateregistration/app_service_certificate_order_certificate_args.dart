// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_certificateregistration_app_service_certificate_order_certificate_args_doc}
/// The set of arguments for AppServiceCertificateOrderCertificate.
/// {@endtemplate}
/// {@macro pulumi_certificateregistration_app_service_certificate_order_certificate_args_doc}
class const AppServiceCertificateOrderCertificateArgs({
  /// Name of the certificate order.
  required final pulumi.Input<String> certificateOrderName,

  /// Key Vault resource Id.
  final pulumi.Input<String?>? keyVaultId,

  /// Key Vault secret name.
  final pulumi.Input<String?>? keyVaultSecretName,

  /// Kind of resource. If the resource is an app, you can refer to https://github.com/Azure/app-service-linux-docs/blob/master/Things_You_Should_Know/kind_property.md#app-service-resource-kind-reference for details supported values for kind.
  final pulumi.Input<String?>? kind,

  /// Resource Location.
  final pulumi.Input<String?>? location,

  /// Name of the certificate.
  final pulumi.Input<String?>? name,

  /// Name of the resource group to which the resource belongs.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateOrderName': certificateOrderName,
      'keyVaultId': ?keyVaultId,
      'keyVaultSecretName': ?keyVaultSecretName,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateOrderName: pulumi.decodeInput(
        map['certificateOrderName'],
        pulumi.decodeString,
      ),
      keyVaultId: pulumi.decodeOptionalInput(
        map['keyVaultId'],
        pulumi.decodeString,
      ),
      keyVaultSecretName: pulumi.decodeOptionalInput(
        map['keyVaultSecretName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
