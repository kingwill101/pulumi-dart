// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_beyondcorp_get_security_gateway_get_security_gateway_args_doc}
/// Arguments for getSecurityGateway.
/// {@endtemplate}
/// {@macro pulumi_beyondcorp_get_security_gateway_get_security_gateway_args_doc}
class const GetSecurityGatewayArgs({
  /// The project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The name of the Security Gateway resource.
  ///
  /// - - -
  required final pulumi.Input<String> securityGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'securityGatewayId': securityGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      securityGatewayId: pulumi.decodeInput(
        map['securityGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
