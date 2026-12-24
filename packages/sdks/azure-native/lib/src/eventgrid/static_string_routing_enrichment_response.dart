// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StaticStringRoutingEnrichmentResponse({
  /// Static routing enrichment key.
  final pulumi.Input<String?>? key,

  /// String type routing enrichment value.
  final pulumi.Input<String?>? value,

  /// Static routing enrichment value type. For e.g. this property value can be 'String'.
  /// Expected value is 'String'.
  required final pulumi.Input<String> valueType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': ?key,
      'value': ?value,
      'valueType': valueType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      valueType: pulumi.decodeInput(map['valueType'], pulumi.decodeString),
    );
  }
}
