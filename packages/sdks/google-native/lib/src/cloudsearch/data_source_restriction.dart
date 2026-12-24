// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filter_options.dart';
import 'source.dart';

/// Restriction on Datasource.
class const DataSourceRestriction({
  /// Filter options restricting the results. If multiple filters are present, they are grouped by object type before joining. Filters with the same object type are joined conjunctively, then the resulting expressions are joined disjunctively. The maximum number of elements is 20. NOTE: Suggest API supports only few filters at the moment: "objecttype", "type" and "mimetype". For now, schema specific filters cannot be used to filter suggestions.
  final pulumi.Input<List<FilterOptions>?>? filterOptions,

  /// The source of restriction.
  final pulumi.Input<Source?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filterOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FilterOptions>,
            List<Map<String, dynamic>>
          >(
            filterOptions,
            (value) =>
                pulumi.Input.encodeList<FilterOptions, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'source':
          ?pulumi.Input.mapOptionalInputValue<Source, Map<String, dynamic>>(
            source,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterOptions: pulumi.decodeOptionalInput(
        map['filterOptions'],
        (value) => pulumi.decodeObjectList(value, FilterOptions.fromMap),
      ),
      source: pulumi.decodeOptionalObjectInput(map['source'], Source.fromMap),
    );
  }
}
