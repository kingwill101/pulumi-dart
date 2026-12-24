// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datascan_data_quality_spec_rule_template_reference_value.dart';

class const DatascanDataQualitySpecRuleTemplateReference({
  /// The resource name of the template entry.
  required final pulumi.Input<String> name,

  /// The map of parameter name and value.
  /// Structure is documented below.
  final pulumi.Input<List<DatascanDataQualitySpecRuleTemplateReferenceValue>?>?
  values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'values':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatascanDataQualitySpecRuleTemplateReferenceValue>,
            List<Map<String, dynamic>>
          >(
            values,
            (value) =>
                pulumi.Input.encodeList<
                  DatascanDataQualitySpecRuleTemplateReferenceValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeObjectList(
          value,
          DatascanDataQualitySpecRuleTemplateReferenceValue.fromMap,
        ),
      ),
    );
  }
}
