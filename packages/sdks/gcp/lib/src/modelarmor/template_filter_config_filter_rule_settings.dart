// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'template_filter_config_filter_rule_settings_rule_set.dart';

class const TemplateFilterConfigFilterRuleSettings({
  /// List of rule sets to be applied to filters.
  /// Structure is documented below.
  final pulumi.Input<List<TemplateFilterConfigFilterRuleSettingsRuleSet>?>?
  ruleSets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ruleSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<TemplateFilterConfigFilterRuleSettingsRuleSet>,
            List<Map<String, dynamic>>
          >(
            ruleSets,
            (value) =>
                pulumi.Input.encodeList<
                  TemplateFilterConfigFilterRuleSettingsRuleSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleSets: pulumi.decodeOptionalInput(
        map['ruleSets'],
        (value) => pulumi.decodeObjectList(
          value,
          TemplateFilterConfigFilterRuleSettingsRuleSet.fromMap,
        ),
      ),
    );
  }
}
