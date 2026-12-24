// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_certificateregistration_get_app_service_certificate_order_certificate_args_doc}
/// Arguments for getAppServiceCertificateOrderCertificate.
/// {@endtemplate}
/// {@macro pulumi_certificateregistration_get_app_service_certificate_order_certificate_args_doc}
class const GetAppServiceCertificateOrderCertificateArgs({
  /// Name of the certificate order.
  required final pulumi.Input<String> certificateOrderName,

  /// Name of the certificate.
  required final pulumi.Input<String> name,

  /// Name of the resource group to which the resource belongs.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateOrderName': certificateOrderName,
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateOrderName: pulumi.decodeInput(
        map['certificateOrderName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
