// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_security_get_security_operator_args_doc}
/// Arguments for getSecurityOperator.
/// {@endtemplate}
/// {@macro pulumi_security_get_security_operator_args_doc}
class const GetSecurityOperatorArgs({
  /// Name of the pricing configuration.
  required final pulumi.Input<String> pricingName,

  /// Name of the security operator.
  required final pulumi.Input<String> securityOperatorName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pricingName': pricingName,
      'securityOperatorName': securityOperatorName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pricingName: pulumi.decodeInput(map['pricingName'], pulumi.decodeString),
      securityOperatorName: pulumi.decodeInput(
        map['securityOperatorName'],
        pulumi.decodeString,
      ),
    );
  }
}
