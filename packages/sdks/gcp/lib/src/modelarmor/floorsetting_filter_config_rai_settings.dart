// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'floorsetting_filter_config_rai_settings_rai_filter.dart';

class const FloorsettingFilterConfigRaiSettings({
  /// List of Responsible AI filters enabled for template.
  /// Structure is documented below.
  required final pulumi.Input<
    List<FloorsettingFilterConfigRaiSettingsRaiFilter>
  >
  raiFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'raiFilters':
          pulumi.Input.mapInputValue<
            List<FloorsettingFilterConfigRaiSettingsRaiFilter>,
            List<Map<String, dynamic>>
          >(
            raiFilters,
            (value) =>
                pulumi.Input.encodeList<
                  FloorsettingFilterConfigRaiSettingsRaiFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      raiFilters: pulumi.decodeInput(
        map['raiFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          FloorsettingFilterConfigRaiSettingsRaiFilter.fromMap,
        ),
      ),
    );
  }
}
