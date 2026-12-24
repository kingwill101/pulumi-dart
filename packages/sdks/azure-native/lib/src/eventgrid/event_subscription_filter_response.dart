import 'package:pulumi/pulumi.dart' as pulumi;

import 'bool_equals_advanced_filter_response.dart';
import 'is_not_null_advanced_filter_response.dart';
import 'is_null_or_undefined_advanced_filter_response.dart';
import 'number_greater_than_advanced_filter_response.dart';
import 'number_greater_than_or_equals_advanced_filter_response.dart';
import 'number_in_advanced_filter_response.dart';
import 'number_in_range_advanced_filter_response.dart';
import 'number_less_than_advanced_filter_response.dart';
import 'number_less_than_or_equals_advanced_filter_response.dart';
import 'number_not_in_advanced_filter_response.dart';
import 'number_not_in_range_advanced_filter_response.dart';
import 'string_begins_with_advanced_filter_response.dart';
import 'string_contains_advanced_filter_response.dart';
import 'string_ends_with_advanced_filter_response.dart';
import 'string_in_advanced_filter_response.dart';
import 'string_not_begins_with_advanced_filter_response.dart';
import 'string_not_contains_advanced_filter_response.dart';
import 'string_not_ends_with_advanced_filter_response.dart';
import 'string_not_in_advanced_filter_response.dart';

/// Filter for the Event Subscription.
class EventSubscriptionFilterResponse {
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

  /// Creates a new [EventSubscriptionFilterResponse].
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
  pulumi.Output<List<EventSubscriptionFilterResponseAdvancedFiltersUnion>?>?
  get advancedFiltersValue => advancedFilters
      ?.toOutput()
      .apply<List<EventSubscriptionFilterResponseAdvancedFiltersUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              List<EventSubscriptionFilterResponseAdvancedFiltersUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    EventSubscriptionFilterResponseAdvancedFiltersUnion
                  >(
                    items,
                    EventSubscriptionFilterResponseAdvancedFiltersUnion
                        .fromValue,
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
sealed class EventSubscriptionFilterResponseAdvancedFiltersUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    EventSubscriptionFilterResponseAdvancedFiltersUnion item => item,
    BoolEqualsAdvancedFilterResponse item =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsBoolEqualsAdvancedFilterResponse(
        item,
      ),
    IsNotNullAdvancedFilterResponse item =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsIsNotNullAdvancedFilterResponse(
        item,
      ),
    IsNullOrUndefinedAdvancedFilterResponse item =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsIsNullOrUndefinedAdvancedFilterResponse(
        item,
      ),
    NumberGreaterThanAdvancedFilterResponse item =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberGreaterThanAdvancedFilterResponse(
        item,
      ),
    NumberGreaterThanOrEqualsAdvancedFilterResponse item =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberGreaterThanOrEqualsAdvancedFilterResponse(
        item,
      ),
    NumberInAdvancedFilterResponse item =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberInAdvancedFilterResponse(
        item,
      ),
    NumberInRangeAdvancedFilterResponse item =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberInRangeAdvancedFilterResponse(
        item,
      ),
    NumberLessThanAdvancedFilterResponse item =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberLessThanAdvancedFilterResponse(
        item,
      ),
    NumberLessThanOrEqualsAdvancedFilterResponse item =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberLessThanOrEqualsAdvancedFilterResponse(
        item,
      ),
    NumberNotInAdvancedFilterResponse item =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberNotInAdvancedFilterResponse(
        item,
      ),
    NumberNotInRangeAdvancedFilterResponse item =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberNotInRangeAdvancedFilterResponse(
        item,
      ),
    StringBeginsWithAdvancedFilterResponse item =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringBeginsWithAdvancedFilterResponse(
        item,
      ),
    StringContainsAdvancedFilterResponse item =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringContainsAdvancedFilterResponse(
        item,
      ),
    StringEndsWithAdvancedFilterResponse item =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringEndsWithAdvancedFilterResponse(
        item,
      ),
    StringInAdvancedFilterResponse item =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringInAdvancedFilterResponse(
        item,
      ),
    StringNotBeginsWithAdvancedFilterResponse item =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringNotBeginsWithAdvancedFilterResponse(
        item,
      ),
    StringNotContainsAdvancedFilterResponse item =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringNotContainsAdvancedFilterResponse(
        item,
      ),
    StringNotEndsWithAdvancedFilterResponse item =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringNotEndsWithAdvancedFilterResponse(
        item,
      ),
    StringNotInAdvancedFilterResponse item =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringNotInAdvancedFilterResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      EventSubscriptionFilterResponseAdvancedFiltersUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid EventSubscriptionFilterResponseAdvancedFiltersUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['operatorType']) {
    'BoolEquals' =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsBoolEqualsAdvancedFilterResponse(
        BoolEqualsAdvancedFilterResponse.fromMap(map),
      ),
    'IsNotNull' =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsIsNotNullAdvancedFilterResponse(
        IsNotNullAdvancedFilterResponse.fromMap(map),
      ),
    'IsNullOrUndefined' =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsIsNullOrUndefinedAdvancedFilterResponse(
        IsNullOrUndefinedAdvancedFilterResponse.fromMap(map),
      ),
    'NumberGreaterThan' =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberGreaterThanAdvancedFilterResponse(
        NumberGreaterThanAdvancedFilterResponse.fromMap(map),
      ),
    'NumberGreaterThanOrEquals' =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberGreaterThanOrEqualsAdvancedFilterResponse(
        NumberGreaterThanOrEqualsAdvancedFilterResponse.fromMap(map),
      ),
    'NumberIn' =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberInAdvancedFilterResponse(
        NumberInAdvancedFilterResponse.fromMap(map),
      ),
    'NumberInRange' =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberInRangeAdvancedFilterResponse(
        NumberInRangeAdvancedFilterResponse.fromMap(map),
      ),
    'NumberLessThan' =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberLessThanAdvancedFilterResponse(
        NumberLessThanAdvancedFilterResponse.fromMap(map),
      ),
    'NumberLessThanOrEquals' =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberLessThanOrEqualsAdvancedFilterResponse(
        NumberLessThanOrEqualsAdvancedFilterResponse.fromMap(map),
      ),
    'NumberNotIn' =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberNotInAdvancedFilterResponse(
        NumberNotInAdvancedFilterResponse.fromMap(map),
      ),
    'NumberNotInRange' =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberNotInRangeAdvancedFilterResponse(
        NumberNotInRangeAdvancedFilterResponse.fromMap(map),
      ),
    'StringBeginsWith' =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringBeginsWithAdvancedFilterResponse(
        StringBeginsWithAdvancedFilterResponse.fromMap(map),
      ),
    'StringContains' =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringContainsAdvancedFilterResponse(
        StringContainsAdvancedFilterResponse.fromMap(map),
      ),
    'StringEndsWith' =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringEndsWithAdvancedFilterResponse(
        StringEndsWithAdvancedFilterResponse.fromMap(map),
      ),
    'StringIn' =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringInAdvancedFilterResponse(
        StringInAdvancedFilterResponse.fromMap(map),
      ),
    'StringNotBeginsWith' =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringNotBeginsWithAdvancedFilterResponse(
        StringNotBeginsWithAdvancedFilterResponse.fromMap(map),
      ),
    'StringNotContains' =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringNotContainsAdvancedFilterResponse(
        StringNotContainsAdvancedFilterResponse.fromMap(map),
      ),
    'StringNotEndsWith' =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringNotEndsWithAdvancedFilterResponse(
        StringNotEndsWithAdvancedFilterResponse.fromMap(map),
      ),
    'StringNotIn' =>
      EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringNotInAdvancedFilterResponse(
        StringNotInAdvancedFilterResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown EventSubscriptionFilterResponseAdvancedFiltersUnion discriminator',
    ),
  };
}

final class const EventSubscriptionFilterResponseAdvancedFiltersUnionAsBoolEqualsAdvancedFilterResponse(
  final BoolEqualsAdvancedFilterResponse value,
) extends EventSubscriptionFilterResponseAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'BoolEquals',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterResponseAdvancedFiltersUnionAsIsNotNullAdvancedFilterResponse(
  final IsNotNullAdvancedFilterResponse value,
) extends EventSubscriptionFilterResponseAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'IsNotNull',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterResponseAdvancedFiltersUnionAsIsNullOrUndefinedAdvancedFilterResponse(
  final IsNullOrUndefinedAdvancedFilterResponse value,
) extends EventSubscriptionFilterResponseAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'IsNullOrUndefined',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberGreaterThanAdvancedFilterResponse(
  final NumberGreaterThanAdvancedFilterResponse value,
) extends EventSubscriptionFilterResponseAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberGreaterThan',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberGreaterThanOrEqualsAdvancedFilterResponse(
  final NumberGreaterThanOrEqualsAdvancedFilterResponse value,
) extends EventSubscriptionFilterResponseAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberGreaterThanOrEquals',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberInAdvancedFilterResponse(
  final NumberInAdvancedFilterResponse value,
) extends EventSubscriptionFilterResponseAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberIn',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberInRangeAdvancedFilterResponse(
  final NumberInRangeAdvancedFilterResponse value,
) extends EventSubscriptionFilterResponseAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberInRange',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberLessThanAdvancedFilterResponse(
  final NumberLessThanAdvancedFilterResponse value,
) extends EventSubscriptionFilterResponseAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberLessThan',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberLessThanOrEqualsAdvancedFilterResponse(
  final NumberLessThanOrEqualsAdvancedFilterResponse value,
) extends EventSubscriptionFilterResponseAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberLessThanOrEquals',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberNotInAdvancedFilterResponse(
  final NumberNotInAdvancedFilterResponse value,
) extends EventSubscriptionFilterResponseAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberNotIn',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterResponseAdvancedFiltersUnionAsNumberNotInRangeAdvancedFilterResponse(
  final NumberNotInRangeAdvancedFilterResponse value,
) extends EventSubscriptionFilterResponseAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'NumberNotInRange',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringBeginsWithAdvancedFilterResponse(
  final StringBeginsWithAdvancedFilterResponse value,
) extends EventSubscriptionFilterResponseAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringBeginsWith',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringContainsAdvancedFilterResponse(
  final StringContainsAdvancedFilterResponse value,
) extends EventSubscriptionFilterResponseAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringContains',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringEndsWithAdvancedFilterResponse(
  final StringEndsWithAdvancedFilterResponse value,
) extends EventSubscriptionFilterResponseAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringEndsWith',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringInAdvancedFilterResponse(
  final StringInAdvancedFilterResponse value,
) extends EventSubscriptionFilterResponseAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringIn',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringNotBeginsWithAdvancedFilterResponse(
  final StringNotBeginsWithAdvancedFilterResponse value,
) extends EventSubscriptionFilterResponseAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringNotBeginsWith',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringNotContainsAdvancedFilterResponse(
  final StringNotContainsAdvancedFilterResponse value,
) extends EventSubscriptionFilterResponseAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringNotContains',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringNotEndsWithAdvancedFilterResponse(
  final StringNotEndsWithAdvancedFilterResponse value,
) extends EventSubscriptionFilterResponseAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringNotEndsWith',
    ...value.toMap(),
  };
}

final class const EventSubscriptionFilterResponseAdvancedFiltersUnionAsStringNotInAdvancedFilterResponse(
  final StringNotInAdvancedFilterResponse value,
) extends EventSubscriptionFilterResponseAdvancedFiltersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'operatorType': 'StringNotIn',
    ...value.toMap(),
  };
}
