// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_get_certificate_order_get_certificate_order_args_doc}
/// Arguments for getCertificateOrder.
/// {@endtemplate}
/// {@macro pulumi_appservice_get_certificate_order_get_certificate_order_args_doc}
class const GetCertificateOrderArgs({
  /// The name of the App Service.
  required final pulumi.Input<String> name,

  /// The Name of the Resource Group where the App Service exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
