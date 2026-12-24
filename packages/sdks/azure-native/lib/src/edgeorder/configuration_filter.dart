// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'child_configuration_filter.dart';
import 'filterable_property.dart';
import 'hierarchy_information.dart';

/// Configuration filters.
class const ConfigurationFilter({
  /// Filter to fetch specific child configurations that exist in the configuration. This must be passed to either fetch a list of specific child configurations, or all child configurations of specific types of child configurations.
  final pulumi.Input<ChildConfigurationFilter?>? childConfigurationFilter,

  /// Filters specific to product.
  final pulumi.Input<List<FilterableProperty>?>? filterableProperty,

  /// Product hierarchy information.
  required final pulumi.Input<HierarchyInformation> hierarchyInformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'childConfigurationFilter':
          ?pulumi.Input.mapOptionalInputValue<
            ChildConfigurationFilter,
            Map<String, dynamic>
          >(childConfigurationFilter, (value) => value.toMap()),
      'filterableProperty':
          ?pulumi.Input.mapOptionalInputValue<
            List<FilterableProperty>,
            List<Map<String, dynamic>>
          >(
            filterableProperty,
            (value) =>
                pulumi.Input.encodeList<
                  FilterableProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hierarchyInformation':
          pulumi.Input.mapInputValue<
            HierarchyInformation,
            Map<String, dynamic>
          >(hierarchyInformation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      childConfigurationFilter: pulumi.decodeOptionalObjectInput(
        map['childConfigurationFilter'],
        ChildConfigurationFilter.fromMap,
      ),
      filterableProperty: pulumi.decodeOptionalInput(
        map['filterableProperty'],
        (value) => pulumi.decodeObjectList(value, FilterableProperty.fromMap),
      ),
      hierarchyInformation: pulumi.decodeObjectInput(
        map['hierarchyInformation'],
        HierarchyInformation.fromMap,
      ),
    );
  }
}
