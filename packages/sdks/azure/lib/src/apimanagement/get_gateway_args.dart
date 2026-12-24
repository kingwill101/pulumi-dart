// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_get_gateway_get_gateway_args_doc}
/// Arguments for getGateway.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_get_gateway_get_gateway_args_doc}
class const GetGatewayArgs({
  /// The ID of the API Management Service in which the Gateway exists.
  required final pulumi.Input<String> apiManagementId,

  /// The name of the API Management Gateway.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiManagementId': apiManagementId, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementId: pulumi.decodeInput(
        map['apiManagementId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
