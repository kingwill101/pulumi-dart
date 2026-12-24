import 'package:pulumi/pulumi.dart' as pulumi;

import 'bool_equals_advanced_filter.dart';
import 'is_not_null_advanced_filter.dart';
import 'is_null_or_undefined_advanced_filter.dart';
import 'number_greater_than_advanced_filter.dart';
import 'number_greater_than_or_equals_advanced_filter.dart';
import 'number_in_advanced_filter.dart';
import 'number_in_range_advanced_filter.dart';
import 'number_less_than_advanced_filter.dart';
import 'number_less_than_or_equals_advanced_filter.dart';
import 'number_not_in_advanced_filter.dart';
import 'number_not_in_range_advanced_filter.dart';
import 'string_begins_with_advanced_filter.dart';
import 'string_contains_advanced_filter.dart';
import 'string_ends_with_advanced_filter.dart';
import 'string_in_advanced_filter.dart';
import 'string_not_begins_with_advanced_filter.dart';
import 'string_not_contains_advanced_filter.dart';
import 'string_not_ends_with_advanced_filter.dart';
import 'string_not_in_advanced_filter.dart';

/// Filter for the Event Subscription.
class EventSubscriptionFilter {
  /// An array of advanced filters that are used for filtering event subscriptions.
  final pulumi.Input<List<dynamic>?>? advancedFilters;

  /// Allows advanced filters to be evaluated against an array of values instead of expecting a singular value.
  final pulumi.Input<bool?>? enableAdvancedFilteringOnArrays;

  /// A list of applicable event types that need to be part of the event subscription. If it is desired to subscribe to all default event types, set the IncludedEventTypes to null.
  final pulumi.Input<List<String>?>? includedEventTypes;

  /// Specifies if the SubjectBeginsWith and SubjectEndsWith properties of the filter
  /// should be compared in a case sensitive manner.
  final pulumi.Input<bool?>? isSubjectCaseSensitive;

  /// An optional string to filter events for an event subscription based on a resource path prefix.
  /// The format of this depends on the publisher of the events.
  /// Wildcard characters are not supported in this path.
  final pulumi.Input<String?>? subjectBeginsWith;

  /// An optional string to filter events for an event subscription based on a resource path suffix.
  /// Wildcard characters are not supported in this path.
  final pulumi.Input<String?>? subjectEndsWith;

  /// Creates a new [EventSubscriptionFilter].
  /// [advancedFilters] An array of advanced filters that are used for filtering event subscriptions.
  /// [enableAdvancedFilteringOnArrays] Allows advanced filters to be evaluated against an array of values instead of expecting a singular value.
  /// [includedEventTypes] A list of applicable event types that need to be part of the event subscription. If it is desired to subscribe to all default event types, set the IncludedEventTypes to null.
  /// [isSubjectCaseSensitive] Specifies if the SubjectBeginsWith and SubjectEndsWith properties of the filter
  /// [subjectBeginsWith] An optional string to filter events for an event subscription based on a resource path prefix.
  /// [subjectEndsWith] An optional string to filter events for an event subscription based on a resource path suffix.
  new({
    this.advancedFilters,
    this.enableAdvancedFilteringOnArrays,
    this.includedEventTypes,
    pulumi.Input<bool?>? isSubjectCaseSensitive,
    this.subjectBeginsWith,
    this.subjectEndsWith,
  }) : isSubjectCaseSensitive =
           isSubjectCaseSensitive ?? pulumi.Input.fromValue(false);

  /// Typed view of [advancedFilters].
  pulumi.Output<List<EventSubscriptionFilterAdvancedFiltersUnion>?>?
  get advancedFiltersValue => advancedFilters
      ?.toOutput()
      .apply<List<EventSubscriptionFilterAdvancedFiltersUnion>?>(
        (value) => pulumi
            .decodeOptional<List<EventSubscriptionFilterAdvancedFiltersUnion>>(
              value,
              (items) => pulumi
                  .decodeList<EventSubscriptionFilterAdvancedFiltersUnion>(
                    items,
                    EventSubscriptionFilterAdvancedFiltersUnion.fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedFilters': ?advancedFilters,
      'enableAdvancedFilteringOnArrays': ?enableAdvancedFilteringOnArrays,
      'includedEventTypes': ?includedEventTypes,
      'isSubjectCaseSensitive': ?isSubjectCaseSensitive,
      'subjectBeginsWith': ?subjectBeginsWith,
      'subjectEndsWith': ?subjectEndsWith,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedFilters: pulumi.decodeOptionalInput(
        map['advancedFilters'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      enableAdvancedFilteringOnArrays: pulumi.decodeOptionalInput(
        map['enableAdvancedFilteringOnArrays'],
        pulumi.decodeBool,
      ),
      includedEventTypes: pulumi.decodeOptionalInput(
        map['includedEventTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isSubjectCaseSensitive: pulumi.decodeOptionalInput(
        map['isSubjectCaseSensitive'],
        pulumi.decodeBool,
      ),
      subjectBeginsWith: pulumi.decodeOptionalInput(
        map['subjectBeginsWith'],
        pulumi.decodeString,
      ),
      subjectEndsWith: pulumi.decodeOptionalInput(
        map['subjectEndsWith'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'operatorType' wire property.
sealed class EventSubscriptionFilterAdvancedFiltersUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    EventSubscriptionFilterAdvancedFiltersUnion item => item,
    BoolEqualsAdvancedFilter item =>
      EventSubscriptionFilterAdvancedFiltersUnionAsBoolEqualsAdvancedFilter(
        item,
      ),
    IsNotNullAdvancedFilter item =>
      EventSubscriptionFilterAdvancedFiltersUnionAsIsNotNullAdvancedFilter(
        item,
      ),
    IsNullOrUndefinedAdvancedFilter item =>
      EventSubscriptionFilterAdvancedFiltersUnionAsIsNullOrUndefinedAdvancedFilter(
        item,
      ),
    NumberGreaterThanAdvancedFilter item =>
      EventSubscriptionFilterAdvancedFiltersUnionAsNumberGreaterThanAdvancedFilter(
        item,
      ),
    NumberGreaterThanOrEqualsAdvancedFilter item =>
      EventSubscriptionFilterAdvancedFiltersUnionAsNumberGreaterThanOrEqualsAdvancedFilter(
        item,
      ),
    NumberInAdvancedFilter item =>
      EventSubscriptionFilterAdvancedFiltersUnionAsNumberInAdvancedFilter(item),
    NumberInRangeAdvancedFilter item =>
      EventSubscriptionFilterAdvancedFiltersUnionAsNumberInRangeAdvancedFilter(
        item,
      ),
    NumberLessThanAdvancedFilter item =>
      EventSubscriptionFilterAdvancedFiltersUnionAsNumberLessThanAdvancedFilter(
        item,
      ),
    NumberLessThanOrEqualsAdvancedFilter item =>
      EventSubscriptionFilterAdvancedFiltersUnionAsNumberLessThanOrEqualsAdvancedFilter(
        item,
      ),
    NumberNotInAdvancedFilter item =>
      EventSubscriptionFilterAdvancedFiltersUnionAsNumberNotInAdvancedFilter(
        item,
      ),
    NumberNotInRangeAdvancedFilter item =>
      EventSubscriptionFilterAdvancedFiltersUnionAsNumberNotInRangeAdvancedFilter(
        item,
      ),
    StringBeginsWithAdvancedFilter item =>
      EventSubscriptionFilterAdvancedFiltersUnionAsStringBeginsWithAdvancedFilter(
        item,
      ),
    StringContainsAdvancedFilter item =>
      EventSubscriptionFilterAdvancedFiltersUnionAsStringContainsAdvancedFilter(
        item,
      ),
    StringEndsWithAdvancedFilter item =>
      EventSubscriptionFilterAdvancedFiltersUnionAsStringEndsWithAdvancedFilter(
        item,
      ),
    StringInAdvancedFilter item =>
      EventSubscriptionFilterAdvancedFiltersUnionAsStringInAdvancedFilter(item),
    StringNotBeginsWithAdvancedFilter item =>
      EventSubscriptionFilterAdvancedFiltersUnionAsStringNotBeginsWithAdvancedFilter(
        item,
      ),
    StringNotContainsAdvancedFilter item =>
      EventSubscriptionFilterAdvancedFiltersUnionAsStringNotContainsAdvancedFilter(
        item,
      ),
    StringNotEndsWithAdvancedFilter item =>
      EventSubscriptionFilterAdvancedFiltersUnionAsStringNotEndsWithAdvancedFilter(
        item,
      ),
    StringNotInAdvancedFilter item =>
      EventSubscriptionFilterAdvancedFiltersUnionAsStringNotInAdvancedFilter(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      EventSubscriptionFilterAdvancedFiltersUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid EventSubscriptionFilterAdvancedFiltersUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['operatorType']) {
    'BoolEquals' =>
      EventSubscriptionFilterAdvancedFiltersUnionAsBoolEqualsAdvancedFilter(
        BoolEqualsAdvancedFilter.fromMap(map),
      ),
    'IsNotNull' =>
      EventSubscriptionFilterAdvancedFiltersUnionAsIsNotNullAdvancedFilter(
        IsNotNullAdvancedFilter.fromMap(map),
      ),
    'IsNullOrUndefined' =>
      EventSubscriptionFilterAdvancedFiltersUnionAsIsNullOrUndefinedAdvancedFilter(
        IsNullOrUndefinedAdvancedFilter.fromMap(map),
      ),
    'NumberGreaterThan' =>
      EventSubscriptionFilterAdvancedFiltersUnionAsNumberGreaterThanAdvancedFilter(
        NumberGreaterThanAdvancedFilter.fromMap(map),
      ),
    'NumberGreaterThanOrEquals' =>
      EventSubscriptionFilterAdvancedFiltersUnionAsNumberGreaterThanOrEqualsAdvancedFilter(
        NumberGreaterThanOrEqualsAdvancedFilter.fromMap(map),
      ),
    'NumberIn' =>
      EventSubscriptionFilterAdvancedFiltersUnionAsNumberInAdvancedFilter(
        NumberInAdvancedFilter.fromMap(map),
      ),
    'NumberInRange' =>
      EventSubscriptionFilterAdvancedFiltersUnionAsNumberInRangeAdvancedFilter(
        NumberInRangeAdvancedFilter.fromMap(map),
      ),
    'NumberLessThan' =>
      EventSubscriptionFilterAdvancedFiltersUnionAsNumberLessThanAdvancedFilter(
        NumberLessThanAdvancedFilter.fromMap(map),
      ),
    'NumberLessThanOrEquals' =>
      EventSubscriptionFilterAdvancedFiltersUnionAsNumberLessThanOrEqualsAdvancedFilter(
        NumberLessThanOrEqualsAdvancedFilter.fromMap(map),
      ),
    'NumberNotIn' =>
      EventSubscriptionFilterAdvancedFiltersUnionAsNumberNotInAdvancedFilter(
        NumberNotInAdvancedFilter.fromMap(map),
      ),
    'NumberNotInRange' =>
      EventSubscriptionFilterAdvancedFiltersUnionAsNumberNotInRangeAdvancedFilter(
        NumberNotInRangeAdvancedFilter.fromMap(map),
      ),
    'StringBeginsWith' =>
      EventSubscriptionFilterAdvancedFiltersUnionAsStringBeginsWithAdvancedFilter(
        StringBeginsWithAdvancedFilter.fromMap(map),
      ),
    'StringContains' =>
      EventSubscriptionFilterAdvancedFiltersUnionAsStringContainsAdvancedFilter(
        StringContainsAdvancedFilter.fromMap(map),
      ),
    'StringEndsWith' =>
      EventSubscriptionFilterAdvancedFiltersUnionAsStringEndsWithAdvancedFilter(
        StringEndsWithAdvancedFilter.fromMap(map),
      ),
    'StringIn' =>
      EventSubscriptionFilterAdvancedFiltersUnionAsStringInAdvancedFilter(
        StringInAdvancedFilter.fromMap(map),
      ),
    'StringNotBeginsWith' =>
      EventSubscriptionFilterAdvancedFiltersUnionAsStringNotBeginsWithAdvancedFilter(
        StringNotBeginsWithAdvancedFilter.fromMap(map),
      ),
    'StringNotContains' =>
      EventSubscriptionFilterAdvancedFiltersUnionAsStringNotContainsAdvancedFilter(
        StringNotContainsAdvancedFilter.fromMap(map),
      ),
    'StringNotEndsWith' =>
      EventSubscriptionFilterAdvancedFiltersUnionAsStringNotEndsWithAdvancedFilter(
        StringNotEndsWithAdvancedFilter.fromMap(map),
      ),
    'StringNotIn' =>
      EventSubscriptionFilterAdvancedFiltersUnionAsStringNotInAdvancedFilter(
        StringNotInAdvancedFilter.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown EventSubscriptionFilterAdvancedFiltersUnion discriminator',
    ),
  };
}

final class const EventSubscriptionFilterAdvancedFiltersUnionAsBoolEqualsAdvancedFilter(
  final BoolEqualsAdvancedFilter value,
) extends EventSubscriptionFilterAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'BoolEquals',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterAdvancedFiltersUnionAsIsNotNullAdvancedFilter(
  final IsNotNullAdvancedFilter value,
) extends EventSubscriptionFilterAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'IsNotNull',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterAdvancedFiltersUnionAsIsNullOrUndefinedAdvancedFilter(
  final IsNullOrUndefinedAdvancedFilter value,
) extends EventSubscriptionFilterAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'IsNullOrUndefined',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterAdvancedFiltersUnionAsNumberGreaterThanAdvancedFilter(
  final NumberGreaterThanAdvancedFilter value,
) extends EventSubscriptionFilterAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberGreaterThan',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterAdvancedFiltersUnionAsNumberGreaterThanOrEqualsAdvancedFilter(
  final NumberGreaterThanOrEqualsAdvancedFilter value,
) extends EventSubscriptionFilterAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberGreaterThanOrEquals',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterAdvancedFiltersUnionAsNumberInAdvancedFilter(
  final NumberInAdvancedFilter value,
) extends EventSubscriptionFilterAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberIn',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterAdvancedFiltersUnionAsNumberInRangeAdvancedFilter(
  final NumberInRangeAdvancedFilter value,
) extends EventSubscriptionFilterAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberInRange',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterAdvancedFiltersUnionAsNumberLessThanAdvancedFilter(
  final NumberLessThanAdvancedFilter value,
) extends EventSubscriptionFilterAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberLessThan',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterAdvancedFiltersUnionAsNumberLessThanOrEqualsAdvancedFilter(
  final NumberLessThanOrEqualsAdvancedFilter value,
) extends EventSubscriptionFilterAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberLessThanOrEquals',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterAdvancedFiltersUnionAsNumberNotInAdvancedFilter(
  final NumberNotInAdvancedFilter value,
) extends EventSubscriptionFilterAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberNotIn',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterAdvancedFiltersUnionAsNumberNotInRangeAdvancedFilter(
  final NumberNotInRangeAdvancedFilter value,
) extends EventSubscriptionFilterAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberNotInRange',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterAdvancedFiltersUnionAsStringBeginsWithAdvancedFilter(
  final StringBeginsWithAdvancedFilter value,
) extends EventSubscriptionFilterAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringBeginsWith',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterAdvancedFiltersUnionAsStringContainsAdvancedFilter(
  final StringContainsAdvancedFilter value,
) extends EventSubscriptionFilterAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringContains',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterAdvancedFiltersUnionAsStringEndsWithAdvancedFilter(
  final StringEndsWithAdvancedFilter value,
) extends EventSubscriptionFilterAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringEndsWith',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterAdvancedFiltersUnionAsStringInAdvancedFilter(
  final StringInAdvancedFilter value,
) extends EventSubscriptionFilterAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringIn',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterAdvancedFiltersUnionAsStringNotBeginsWithAdvancedFilter(
  final StringNotBeginsWithAdvancedFilter value,
) extends EventSubscriptionFilterAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringNotBeginsWith',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterAdvancedFiltersUnionAsStringNotContainsAdvancedFilter(
  final StringNotContainsAdvancedFilter value,
) extends EventSubscriptionFilterAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringNotContains',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterAdvancedFiltersUnionAsStringNotEndsWithAdvancedFilter(
  final StringNotEndsWithAdvancedFilter value,
) extends EventSubscriptionFilterAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringNotEndsWith',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterAdvancedFiltersUnionAsStringNotInAdvancedFilter(
  final StringNotInAdvancedFilter value,
) extends EventSubscriptionFilterAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringNotIn',
    ...value.toMap(),
  };
}
