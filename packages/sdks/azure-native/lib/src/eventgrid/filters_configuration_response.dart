import 'package:pulumi/pulumi.dart' as pulumi;

import 'bool_equals_filter_response.dart';
import 'is_not_null_filter_response.dart';
import 'is_null_or_undefined_filter_response.dart';
import 'number_greater_than_filter_response.dart';
import 'number_greater_than_or_equals_filter_response.dart';
import 'number_in_filter_response.dart';
import 'number_in_range_filter_response.dart';
import 'number_less_than_filter_response.dart';
import 'number_less_than_or_equals_filter_response.dart';
import 'number_not_in_filter_response.dart';
import 'number_not_in_range_filter_response.dart';
import 'string_begins_with_filter_response.dart';
import 'string_contains_filter_response.dart';
import 'string_ends_with_filter_response.dart';
import 'string_in_filter_response.dart';
import 'string_not_begins_with_filter_response.dart';
import 'string_not_contains_filter_response.dart';
import 'string_not_ends_with_filter_response.dart';
import 'string_not_in_filter_response.dart';

/// Filters configuration for the Event Subscription.
class const FiltersConfigurationResponse({
  /// An array of filters that are used for filtering event subscriptions.
  final pulumi.Input<List<dynamic>?>? filters,

  /// A list of applicable event types that need to be part of the event subscription. If it is desired to subscribe to all default event types, set the IncludedEventTypes to null.
  final pulumi.Input<List<String>?>? includedEventTypes,
}) {
  /// Typed view of [filters].
  pulumi.Output<List<FiltersConfigurationResponseFiltersUnion>?>?
  get filtersValue => filters
      ?.toOutput()
      .apply<List<FiltersConfigurationResponseFiltersUnion>?>(
        (value) => pulumi
            .decodeOptional<List<FiltersConfigurationResponseFiltersUnion>>(
              value,
              (items) =>
                  pulumi.decodeList<FiltersConfigurationResponseFiltersUnion>(
                    items,
                    FiltersConfigurationResponseFiltersUnion.fromValue,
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
sealed class FiltersConfigurationResponseFiltersUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    FiltersConfigurationResponseFiltersUnion item => item,
    BoolEqualsFilterResponse item =>
      FiltersConfigurationResponseFiltersUnionAsBoolEqualsFilterResponse(item),
    IsNotNullFilterResponse item =>
      FiltersConfigurationResponseFiltersUnionAsIsNotNullFilterResponse(item),
    IsNullOrUndefinedFilterResponse item =>
      FiltersConfigurationResponseFiltersUnionAsIsNullOrUndefinedFilterResponse(
        item,
      ),
    NumberGreaterThanFilterResponse item =>
      FiltersConfigurationResponseFiltersUnionAsNumberGreaterThanFilterResponse(
        item,
      ),
    NumberGreaterThanOrEqualsFilterResponse item =>
      FiltersConfigurationResponseFiltersUnionAsNumberGreaterThanOrEqualsFilterResponse(
        item,
      ),
    NumberInFilterResponse item =>
      FiltersConfigurationResponseFiltersUnionAsNumberInFilterResponse(item),
    NumberInRangeFilterResponse item =>
      FiltersConfigurationResponseFiltersUnionAsNumberInRangeFilterResponse(
        item,
      ),
    NumberLessThanFilterResponse item =>
      FiltersConfigurationResponseFiltersUnionAsNumberLessThanFilterResponse(
        item,
      ),
    NumberLessThanOrEqualsFilterResponse item =>
      FiltersConfigurationResponseFiltersUnionAsNumberLessThanOrEqualsFilterResponse(
        item,
      ),
    NumberNotInFilterResponse item =>
      FiltersConfigurationResponseFiltersUnionAsNumberNotInFilterResponse(item),
    NumberNotInRangeFilterResponse item =>
      FiltersConfigurationResponseFiltersUnionAsNumberNotInRangeFilterResponse(
        item,
      ),
    StringBeginsWithFilterResponse item =>
      FiltersConfigurationResponseFiltersUnionAsStringBeginsWithFilterResponse(
        item,
      ),
    StringContainsFilterResponse item =>
      FiltersConfigurationResponseFiltersUnionAsStringContainsFilterResponse(
        item,
      ),
    StringEndsWithFilterResponse item =>
      FiltersConfigurationResponseFiltersUnionAsStringEndsWithFilterResponse(
        item,
      ),
    StringInFilterResponse item =>
      FiltersConfigurationResponseFiltersUnionAsStringInFilterResponse(item),
    StringNotBeginsWithFilterResponse item =>
      FiltersConfigurationResponseFiltersUnionAsStringNotBeginsWithFilterResponse(
        item,
      ),
    StringNotContainsFilterResponse item =>
      FiltersConfigurationResponseFiltersUnionAsStringNotContainsFilterResponse(
        item,
      ),
    StringNotEndsWithFilterResponse item =>
      FiltersConfigurationResponseFiltersUnionAsStringNotEndsWithFilterResponse(
        item,
      ),
    StringNotInFilterResponse item =>
      FiltersConfigurationResponseFiltersUnionAsStringNotInFilterResponse(item),
    Map map => pulumi.decodeObject(
      map,
      FiltersConfigurationResponseFiltersUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid FiltersConfigurationResponseFiltersUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['operatorType']) {
    'BoolEquals' =>
      FiltersConfigurationResponseFiltersUnionAsBoolEqualsFilterResponse(
        BoolEqualsFilterResponse.fromMap(map),
      ),
    'IsNotNull' =>
      FiltersConfigurationResponseFiltersUnionAsIsNotNullFilterResponse(
        IsNotNullFilterResponse.fromMap(map),
      ),
    'IsNullOrUndefined' =>
      FiltersConfigurationResponseFiltersUnionAsIsNullOrUndefinedFilterResponse(
        IsNullOrUndefinedFilterResponse.fromMap(map),
      ),
    'NumberGreaterThan' =>
      FiltersConfigurationResponseFiltersUnionAsNumberGreaterThanFilterResponse(
        NumberGreaterThanFilterResponse.fromMap(map),
      ),
    'NumberGreaterThanOrEquals' =>
      FiltersConfigurationResponseFiltersUnionAsNumberGreaterThanOrEqualsFilterResponse(
        NumberGreaterThanOrEqualsFilterResponse.fromMap(map),
      ),
    'NumberIn' =>
      FiltersConfigurationResponseFiltersUnionAsNumberInFilterResponse(
        NumberInFilterResponse.fromMap(map),
      ),
    'NumberInRange' =>
      FiltersConfigurationResponseFiltersUnionAsNumberInRangeFilterResponse(
        NumberInRangeFilterResponse.fromMap(map),
      ),
    'NumberLessThan' =>
      FiltersConfigurationResponseFiltersUnionAsNumberLessThanFilterResponse(
        NumberLessThanFilterResponse.fromMap(map),
      ),
    'NumberLessThanOrEquals' =>
      FiltersConfigurationResponseFiltersUnionAsNumberLessThanOrEqualsFilterResponse(
        NumberLessThanOrEqualsFilterResponse.fromMap(map),
      ),
    'NumberNotIn' =>
      FiltersConfigurationResponseFiltersUnionAsNumberNotInFilterResponse(
        NumberNotInFilterResponse.fromMap(map),
      ),
    'NumberNotInRange' =>
      FiltersConfigurationResponseFiltersUnionAsNumberNotInRangeFilterResponse(
        NumberNotInRangeFilterResponse.fromMap(map),
      ),
    'StringBeginsWith' =>
      FiltersConfigurationResponseFiltersUnionAsStringBeginsWithFilterResponse(
        StringBeginsWithFilterResponse.fromMap(map),
      ),
    'StringContains' =>
      FiltersConfigurationResponseFiltersUnionAsStringContainsFilterResponse(
        StringContainsFilterResponse.fromMap(map),
      ),
    'StringEndsWith' =>
      FiltersConfigurationResponseFiltersUnionAsStringEndsWithFilterResponse(
        StringEndsWithFilterResponse.fromMap(map),
      ),
    'StringIn' =>
      FiltersConfigurationResponseFiltersUnionAsStringInFilterResponse(
        StringInFilterResponse.fromMap(map),
      ),
    'StringNotBeginsWith' =>
      FiltersConfigurationResponseFiltersUnionAsStringNotBeginsWithFilterResponse(
        StringNotBeginsWithFilterResponse.fromMap(map),
      ),
    'StringNotContains' =>
      FiltersConfigurationResponseFiltersUnionAsStringNotContainsFilterResponse(
        StringNotContainsFilterResponse.fromMap(map),
      ),
    'StringNotEndsWith' =>
      FiltersConfigurationResponseFiltersUnionAsStringNotEndsWithFilterResponse(
        StringNotEndsWithFilterResponse.fromMap(map),
      ),
    'StringNotIn' =>
      FiltersConfigurationResponseFiltersUnionAsStringNotInFilterResponse(
        StringNotInFilterResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown FiltersConfigurationResponseFiltersUnion discriminator',
    ),
  };
}

final class const FiltersConfigurationResponseFiltersUnionAsBoolEqualsFilterResponse(
  final BoolEqualsFilterResponse value,
) extends FiltersConfigurationResponseFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'BoolEquals',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationResponseFiltersUnionAsIsNotNullFilterResponse(
  final IsNotNullFilterResponse value,
) extends FiltersConfigurationResponseFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'IsNotNull',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationResponseFiltersUnionAsIsNullOrUndefinedFilterResponse(
  final IsNullOrUndefinedFilterResponse value,
) extends FiltersConfigurationResponseFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'IsNullOrUndefined',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationResponseFiltersUnionAsNumberGreaterThanFilterResponse(
  final NumberGreaterThanFilterResponse value,
) extends FiltersConfigurationResponseFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberGreaterThan',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationResponseFiltersUnionAsNumberGreaterThanOrEqualsFilterResponse(
  final NumberGreaterThanOrEqualsFilterResponse value,
) extends FiltersConfigurationResponseFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberGreaterThanOrEquals',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationResponseFiltersUnionAsNumberInFilterResponse(
  final NumberInFilterResponse value,
) extends FiltersConfigurationResponseFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberIn',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationResponseFiltersUnionAsNumberInRangeFilterResponse(
  final NumberInRangeFilterResponse value,
) extends FiltersConfigurationResponseFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberInRange',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationResponseFiltersUnionAsNumberLessThanFilterResponse(
  final NumberLessThanFilterResponse value,
) extends FiltersConfigurationResponseFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberLessThan',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationResponseFiltersUnionAsNumberLessThanOrEqualsFilterResponse(
  final NumberLessThanOrEqualsFilterResponse value,
) extends FiltersConfigurationResponseFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberLessThanOrEquals',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationResponseFiltersUnionAsNumberNotInFilterResponse(
  final NumberNotInFilterResponse value,
) extends FiltersConfigurationResponseFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberNotIn',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationResponseFiltersUnionAsNumberNotInRangeFilterResponse(
  final NumberNotInRangeFilterResponse value,
) extends FiltersConfigurationResponseFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberNotInRange',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationResponseFiltersUnionAsStringBeginsWithFilterResponse(
  final StringBeginsWithFilterResponse value,
) extends FiltersConfigurationResponseFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringBeginsWith',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationResponseFiltersUnionAsStringContainsFilterResponse(
  final StringContainsFilterResponse value,
) extends FiltersConfigurationResponseFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringContains',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationResponseFiltersUnionAsStringEndsWithFilterResponse(
  final StringEndsWithFilterResponse value,
) extends FiltersConfigurationResponseFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringEndsWith',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationResponseFiltersUnionAsStringInFilterResponse(
  final StringInFilterResponse value,
) extends FiltersConfigurationResponseFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringIn',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationResponseFiltersUnionAsStringNotBeginsWithFilterResponse(
  final StringNotBeginsWithFilterResponse value,
) extends FiltersConfigurationResponseFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringNotBeginsWith',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationResponseFiltersUnionAsStringNotContainsFilterResponse(
  final StringNotContainsFilterResponse value,
) extends FiltersConfigurationResponseFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringNotContains',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationResponseFiltersUnionAsStringNotEndsWithFilterResponse(
  final StringNotEndsWithFilterResponse value,
) extends FiltersConfigurationResponseFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringNotEndsWith',
    ...value.toMap(),
  };
}

final class const FiltersConfigurationResponseFiltersUnionAsStringNotInFilterResponse(
  final StringNotInFilterResponse value,
) extends FiltersConfigurationResponseFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringNotIn',
    ...value.toMap(),
  };
}
