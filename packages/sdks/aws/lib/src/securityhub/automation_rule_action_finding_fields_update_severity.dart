// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomationRuleActionFindingFieldsUpdateSeverity({
  /// The severity value of the finding. The allowed values are the following `INFORMATIONAL`, `LOW`, `MEDIUM`, `HIGH` and `CRITICAL`.
  final pulumi.Input<String?>? label,

  /// The native severity as defined by the AWS service or integrated partner product that generated the finding.
  final pulumi.Input<double?>? product,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'label': ?label, 'product': ?product};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      product: pulumi.decodeOptionalInput(map['product'], pulumi.decodeNumber),
    );
  }
}
