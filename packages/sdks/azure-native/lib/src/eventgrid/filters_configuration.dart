import 'package:pulumi/pulumi.dart' as pulumi;

import 'bool_equals_filter.dart';
import 'is_not_null_filter.dart';
import 'is_null_or_undefined_filter.dart';
import 'number_greater_than_filter.dart';
import 'number_greater_than_or_equals_filter.dart';
import 'number_in_filter.dart';
import 'number_in_range_filter.dart';
import 'number_less_than_filter.dart';
import 'number_less_than_or_equals_filter.dart';
import 'number_not_in_filter.dart';
import 'number_not_in_range_filter.dart';
import 'string_begins_with_filter.dart';
import 'string_contains_filter.dart';
import 'string_ends_with_filter.dart';
import 'string_in_filter.dart';
import 'string_not_begins_with_filter.dart';
import 'string_not_contains_filter.dart';
import 'string_not_ends_with_filter.dart';
import 'string_not_in_filter.dart';

/// Filters configuration for the Event Subscription.
class const FiltersConfiguration({
  /// An array of filters that are used for filtering event subscriptions.
  final pulumi.Input<List<dynamic>?>? filters,

  /// A list of applicable event types that need to be part of the event subscription. If it is desired to subscribe to all default event types, set the IncludedEventTypes to null.
  final pulumi.Input<List<String>?>? includedEventTypes,
}) {
  /// Typed view of [filters].
  pulumi.Output<List<FiltersConfigurationFiltersUnion>?>? get filtersValue =>
      filters?.toOutput().apply<List<FiltersConfigurationFiltersUnion>?>(
        (value) =>
            pulumi.decodeOptional<List<FiltersConfigurationFiltersUnion>>(
              value,
              (items) => pulumi.decodeList<FiltersConfigurationFiltersUnion>(
                items,
                FiltersConfigurationFiltersUnion.fromValue,
              ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?filters,
      'includedEventTypes': ?includedEventTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      includedEventTypes: pulumi.decodeOptionalInput(
        map['includedEventTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'operatorType' wire property.
sealed class FiltersConfigurationFiltersUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FiltersConfigurationFiltersUnion item => item,
    BoolEqualsFilter item => FiltersConfigurationFiltersUnionAsBoolEqualsFilter(
      item,
    ),
    IsNotNullFilter item => FiltersConfigurationFiltersUnionAsIsNotNullFilter(
      item,
    ),
    IsNullOrUndefinedFilter item =>
      FiltersConfigurationFiltersUnionAsIsNullOrUndefinedFilter(item),
    NumberGreaterThanFilter item =>
      FiltersConfigurationFiltersUnionAsNumberGreaterThanFilter(item),
    NumberGreaterThanOrEqualsFilter item =>
      FiltersConfigurationFiltersUnionAsNumberGreaterThanOrEqualsFilter(item),
    NumberInFilter item => FiltersConfigurationFiltersUnionAsNumberInFilter(
      item,
    ),
    NumberInRangeFilter item =>
      FiltersConfigurationFiltersUnionAsNumberInRangeFilter(item),
    NumberLessThanFilter item =>
      FiltersConfigurationFiltersUnionAsNumberLessThanFilter(item),
    NumberLessThanOrEqualsFilter item =>
      FiltersConfigurationFiltersUnionAsNumberLessThanOrEqualsFilter(item),
    NumberNotInFilter item =>
      FiltersConfigurationFiltersUnionAsNumberNotInFilter(item),
    NumberNotInRangeFilter item =>
      FiltersConfigurationFiltersUnionAsNumberNotInRangeFilter(item),
    StringBeginsWithFilter item =>
      FiltersConfigurationFiltersUnionAsStringBeginsWithFilter(item),
    StringContainsFilter item =>
      FiltersConfigurationFiltersUnionAsStringContainsFilter(item),
    StringEndsWithFilter item =>
      FiltersConfigurationFiltersUnionAsStringEndsWithFilter(item),
    StringInFilter item => FiltersConfigurationFiltersUnionAsStringInFilter(
      item,
    ),
    StringNotBeginsWithFilter item =>
      FiltersConfigurationFiltersUnionAsStringNotBeginsWithFilter(item),
    StringNotContainsFilter item =>
      FiltersConfigurationFiltersUnionAsStringNotContainsFilter(item),
    StringNotEndsWithFilter item =>
      FiltersConfigurationFiltersUnionAsStringNotEndsWithFilter(item),
    StringNotInFilter item =>
      FiltersConfigurationFiltersUnionAsStringNotInFilter(item),
    Map map => pulumi.decodeObject(
      map,
      FiltersConfigurationFiltersUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid FiltersConfigurationFiltersUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['operatorType']) {
    'BoolEquals' => FiltersConfigurationFiltersUnionAsBoolEqualsFilter(
      BoolEqualsFilter.fromMap(map),
    ),
    'IsNotNull' => FiltersConfigurationFiltersUnionAsIsNotNullFilter(
      IsNotNullFilter.fromMap(map),
    ),
    'IsNullOrUndefined' =>
      FiltersConfigurationFiltersUnionAsIsNullOrUndefinedFilter(
        IsNullOrUndefinedFilter.fromMap(map),
      ),
    'NumberGreaterThan' =>
      FiltersConfigurationFiltersUnionAsNumberGreaterThanFilter(
        NumberGreaterThanFilter.fromMap(map),
      ),
    'NumberGreaterThanOrEquals' =>
      FiltersConfigurationFiltersUnionAsNumberGreaterThanOrEqualsFilter(
        NumberGreaterThanOrEqualsFilter.fromMap(map),
      ),
    'NumberIn' => FiltersConfigurationFiltersUnionAsNumberInFilter(
      NumberInFilter.fromMap(map),
    ),
    'NumberInRange' => FiltersConfigurationFiltersUnionAsNumberInRangeFilter(
      NumberInRangeFilter.fromMap(map),
    ),
    'NumberLessThan' => FiltersConfigurationFiltersUnionAsNumberLessThanFilter(
      NumberLessThanFilter.fromMap(map),
    ),
    'NumberLessThanOrEquals' =>
      FiltersConfigurationFiltersUnionAsNumberLessThanOrEqualsFilter(
        NumberLessThanOrEqualsFilter.fromMap(map),
      ),
    'NumberNotIn' => FiltersConfigurationFiltersUnionAsNumberNotInFilter(
      NumberNotInFilter.fromMap(map),
    ),
    'NumberNotInRange' =>
      FiltersConfigurationFiltersUnionAsNumberNotInRangeFilter(
        NumberNotInRangeFilter.fromMap(map),
      ),
    'StringBeginsWith' =>
      FiltersConfigurationFiltersUnionAsStringBeginsWithFilter(
        StringBeginsWithFilter.fromMap(map),
      ),
    'StringContains' => FiltersConfigurationFiltersUnionAsStringContainsFilter(
      StringContainsFilter.fromMap(map),
    ),
    'StringEndsWith' => FiltersConfigurationFiltersUnionAsStringEndsWithFilter(
      StringEndsWithFilter.fromMap(map),
    ),
    'StringIn' => FiltersConfigurationFiltersUnionAsStringInFilter(
      StringInFilter.fromMap(map),
    ),
    'StringNotBeginsWith' =>
      FiltersConfigurationFiltersUnionAsStringNotBeginsWithFilter(
        StringNotBeginsWithFilter.fromMap(map),
      ),
    'StringNotContains' =>
      FiltersConfigurationFiltersUnionAsStringNotContainsFilter(
        StringNotContainsFilter.fromMap(map),
      ),
    'StringNotEndsWith' =>
      FiltersConfigurationFiltersUnionAsStringNotEndsWithFilter(
        StringNotEndsWithFilter.fromMap(map),
      ),
    'StringNotIn' => FiltersConfigurationFiltersUnionAsStringNotInFilter(
      StringNotInFilter.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown FiltersConfigurationFiltersUnion discriminator',
    ),
  };
}

final class const FiltersConfigurationFiltersUnionAsBoolEqualsFilter(
  final BoolEqualsFilter value,
) extends FiltersConfigurationFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'BoolEquals',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationFiltersUnionAsIsNotNullFilter(
  final IsNotNullFilter value,
) extends FiltersConfigurationFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'IsNotNull',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationFiltersUnionAsIsNullOrUndefinedFilter(
  final IsNullOrUndefinedFilter value,
) extends FiltersConfigurationFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'IsNullOrUndefined',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationFiltersUnionAsNumberGreaterThanFilter(
  final NumberGreaterThanFilter value,
) extends FiltersConfigurationFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberGreaterThan',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationFiltersUnionAsNumberGreaterThanOrEqualsFilter(
  final NumberGreaterThanOrEqualsFilter value,
) extends FiltersConfigurationFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberGreaterThanOrEquals',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationFiltersUnionAsNumberInFilter(
  final NumberInFilter value,
) extends FiltersConfigurationFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberIn',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationFiltersUnionAsNumberInRangeFilter(
  final NumberInRangeFilter value,
) extends FiltersConfigurationFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberInRange',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationFiltersUnionAsNumberLessThanFilter(
  final NumberLessThanFilter value,
) extends FiltersConfigurationFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberLessThan',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationFiltersUnionAsNumberLessThanOrEqualsFilter(
  final NumberLessThanOrEqualsFilter value,
) extends FiltersConfigurationFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberLessThanOrEquals',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationFiltersUnionAsNumberNotInFilter(
  final NumberNotInFilter value,
) extends FiltersConfigurationFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberNotIn',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationFiltersUnionAsNumberNotInRangeFilter(
  final NumberNotInRangeFilter value,
) extends FiltersConfigurationFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberNotInRange',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationFiltersUnionAsStringBeginsWithFilter(
  final StringBeginsWithFilter value,
) extends FiltersConfigurationFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringBeginsWith',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationFiltersUnionAsStringContainsFilter(
  final StringContainsFilter value,
) extends FiltersConfigurationFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringContains',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationFiltersUnionAsStringEndsWithFilter(
  final StringEndsWithFilter value,
) extends FiltersConfigurationFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringEndsWith',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationFiltersUnionAsStringInFilter(
  final StringInFilter value,
) extends FiltersConfigurationFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringIn',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationFiltersUnionAsStringNotBeginsWithFilter(
  final StringNotBeginsWithFilter value,
) extends FiltersConfigurationFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringNotBeginsWith',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationFiltersUnionAsStringNotContainsFilter(
  final StringNotContainsFilter value,
) extends FiltersConfigurationFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringNotContains',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationFiltersUnionAsStringNotEndsWithFilter(
  final StringNotEndsWithFilter value,
) extends FiltersConfigurationFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringNotEndsWith',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationFiltersUnionAsStringNotInFilter(
  final StringNotInFilter value,
) extends FiltersConfigurationFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringNotIn',
    ...value.toMap(),
  };
}
