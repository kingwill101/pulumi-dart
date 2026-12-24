// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationGatewayWafConfigurationExclusion({
  /// Match variable of the exclusion rule.
  required final pulumi.Input<String> matchVariable,

  /// String value which will be used for the filter operation.
  required final pulumi.Input<String> selector,

  /// Operator which will be used to search in the variable content.
  required final pulumi.Input<String> selectorMatchOperator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchVariable': matchVariable,
      'selector': selector,
      'selectorMatchOperator': selectorMatchOperator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchVariable: pulumi.decodeInput(
        map['matchVariable'],
        pulumi.decodeString,
      ),
      selector: pulumi.decodeInput(map['selector'], pulumi.decodeString),
      selectorMatchOperator: pulumi.decodeInput(
        map['selectorMatchOperator'],
        pulumi.decodeString,
      ),
    );
  }
}
