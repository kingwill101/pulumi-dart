// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_topic_event_subscription_advanced_filter_bool_equal.dart';
import 'system_topic_event_subscription_advanced_filter_is_not_null.dart';
import 'system_topic_event_subscription_advanced_filter_is_null_or_undefined.dart';
import 'system_topic_event_subscription_advanced_filter_number_greater_than.dart';
import 'system_topic_event_subscription_advanced_filter_number_greater_than_or_equal.dart';
import 'system_topic_event_subscription_advanced_filter_number_in.dart';
import 'system_topic_event_subscription_advanced_filter_number_in_range.dart';
import 'system_topic_event_subscription_advanced_filter_number_less_than.dart';
import 'system_topic_event_subscription_advanced_filter_number_less_than_or_equal.dart';
import 'system_topic_event_subscription_advanced_filter_number_not_in.dart';
import 'system_topic_event_subscription_advanced_filter_number_not_in_range.dart';
import 'system_topic_event_subscription_advanced_filter_string_begins_with.dart';
import 'system_topic_event_subscription_advanced_filter_string_contain.dart';
import 'system_topic_event_subscription_advanced_filter_string_ends_with.dart';
import 'system_topic_event_subscription_advanced_filter_string_in.dart';
import 'system_topic_event_subscription_advanced_filter_string_not_begins_with.dart';
import 'system_topic_event_subscription_advanced_filter_string_not_contain.dart';
import 'system_topic_event_subscription_advanced_filter_string_not_ends_with.dart';
import 'system_topic_event_subscription_advanced_filter_string_not_in.dart';

class const SystemTopicEventSubscriptionAdvancedFilter({
  /// Compares a value of an event using a single boolean value.
  final pulumi.Input<
    List<SystemTopicEventSubscriptionAdvancedFilterBoolEqual>?
  >?
  boolEquals,

  /// Evaluates if a value of an event isn't NULL or undefined.
  final pulumi.Input<
    List<SystemTopicEventSubscriptionAdvancedFilterIsNotNull>?
  >?
  isNotNulls,

  /// Evaluates if a value of an event is NULL or undefined.
  ///
  /// Each nested block consists of a key and a value(s) element.
  final pulumi.Input<
    List<SystemTopicEventSubscriptionAdvancedFilterIsNullOrUndefined>?
  >?
  isNullOrUndefineds,

  /// Compares a value of an event using a single floating point number.
  final pulumi.Input<
    List<SystemTopicEventSubscriptionAdvancedFilterNumberGreaterThanOrEqual>?
  >?
  numberGreaterThanOrEquals,

  /// Compares a value of an event using a single floating point number.
  final pulumi.Input<
    List<SystemTopicEventSubscriptionAdvancedFilterNumberGreaterThan>?
  >?
  numberGreaterThans,

  /// Compares a value of an event using multiple floating point number ranges.
  final pulumi.Input<
    List<SystemTopicEventSubscriptionAdvancedFilterNumberInRange>?
  >?
  numberInRanges,

  /// Compares a value of an event using multiple floating point numbers.
  final pulumi.Input<List<SystemTopicEventSubscriptionAdvancedFilterNumberIn>?>?
  numberIns,

  /// Compares a value of an event using a single floating point number.
  final pulumi.Input<
    List<SystemTopicEventSubscriptionAdvancedFilterNumberLessThanOrEqual>?
  >?
  numberLessThanOrEquals,

  /// Compares a value of an event using a single floating point number.
  final pulumi.Input<
    List<SystemTopicEventSubscriptionAdvancedFilterNumberLessThan>?
  >?
  numberLessThans,

  /// Compares a value of an event using multiple floating point number ranges.
  final pulumi.Input<
    List<SystemTopicEventSubscriptionAdvancedFilterNumberNotInRange>?
  >?
  numberNotInRanges,

  /// Compares a value of an event using multiple floating point numbers.
  final pulumi.Input<
    List<SystemTopicEventSubscriptionAdvancedFilterNumberNotIn>?
  >?
  numberNotIns,

  /// Compares a value of an event using multiple string values.
  final pulumi.Input<
    List<SystemTopicEventSubscriptionAdvancedFilterStringBeginsWith>?
  >?
  stringBeginsWiths,

  /// Compares a value of an event using multiple string values.
  final pulumi.Input<
    List<SystemTopicEventSubscriptionAdvancedFilterStringContain>?
  >?
  stringContains,

  /// Compares a value of an event using multiple string values.
  final pulumi.Input<
    List<SystemTopicEventSubscriptionAdvancedFilterStringEndsWith>?
  >?
  stringEndsWiths,

  /// Compares a value of an event using multiple string values.
  final pulumi.Input<List<SystemTopicEventSubscriptionAdvancedFilterStringIn>?>?
  stringIns,

  /// Compares a value of an event using multiple string values.
  final pulumi.Input<
    List<SystemTopicEventSubscriptionAdvancedFilterStringNotBeginsWith>?
  >?
  stringNotBeginsWiths,

  /// Compares a value of an event using multiple string values.
  final pulumi.Input<
    List<SystemTopicEventSubscriptionAdvancedFilterStringNotContain>?
  >?
  stringNotContains,

  /// Compares a value of an event using multiple string values.
  final pulumi.Input<
    List<SystemTopicEventSubscriptionAdvancedFilterStringNotEndsWith>?
  >?
  stringNotEndsWiths,

  /// Compares a value of an event using multiple string values.
  final pulumi.Input<
    List<SystemTopicEventSubscriptionAdvancedFilterStringNotIn>?
  >?
  stringNotIns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'boolEquals':
          ?pulumi.Input.mapOptionalInputValue<
            List<SystemTopicEventSubscriptionAdvancedFilterBoolEqual>,
            List<Map<String, dynamic>>
          >(
            boolEquals,
            (value) =>
                pulumi.Input.encodeList<
                  SystemTopicEventSubscriptionAdvancedFilterBoolEqual,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isNotNulls':
          ?pulumi.Input.mapOptionalInputValue<
            List<SystemTopicEventSubscriptionAdvancedFilterIsNotNull>,
            List<Map<String, dynamic>>
          >(
            isNotNulls,
            (value) =>
                pulumi.Input.encodeList<
                  SystemTopicEventSubscriptionAdvancedFilterIsNotNull,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isNullOrUndefineds':
          ?pulumi.Input.mapOptionalInputValue<
            List<SystemTopicEventSubscriptionAdvancedFilterIsNullOrUndefined>,
            List<Map<String, dynamic>>
          >(
            isNullOrUndefineds,
            (value) =>
                pulumi.Input.encodeList<
                  SystemTopicEventSubscriptionAdvancedFilterIsNullOrUndefined,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'numberGreaterThanOrEquals':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              SystemTopicEventSubscriptionAdvancedFilterNumberGreaterThanOrEqual
            >,
            List<Map<String, dynamic>>
          >(
            numberGreaterThanOrEquals,
            (value) =>
                pulumi.Input.encodeList<
                  SystemTopicEventSubscriptionAdvancedFilterNumberGreaterThanOrEqual,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'numberGreaterThans':
          ?pulumi.Input.mapOptionalInputValue<
            List<SystemTopicEventSubscriptionAdvancedFilterNumberGreaterThan>,
            List<Map<String, dynamic>>
          >(
            numberGreaterThans,
            (value) =>
                pulumi.Input.encodeList<
                  SystemTopicEventSubscriptionAdvancedFilterNumberGreaterThan,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'numberInRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<SystemTopicEventSubscriptionAdvancedFilterNumberInRange>,
            List<Map<String, dynamic>>
          >(
            numberInRanges,
            (value) =>
                pulumi.Input.encodeList<
                  SystemTopicEventSubscriptionAdvancedFilterNumberInRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'numberIns':
          ?pulumi.Input.mapOptionalInputValue<
            List<SystemTopicEventSubscriptionAdvancedFilterNumberIn>,
            List<Map<String, dynamic>>
          >(
            numberIns,
            (value) =>
                pulumi.Input.encodeList<
                  SystemTopicEventSubscriptionAdvancedFilterNumberIn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'numberLessThanOrEquals':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              SystemTopicEventSubscriptionAdvancedFilterNumberLessThanOrEqual
            >,
            List<Map<String, dynamic>>
          >(
            numberLessThanOrEquals,
            (value) =>
                pulumi.Input.encodeList<
                  SystemTopicEventSubscriptionAdvancedFilterNumberLessThanOrEqual,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'numberLessThans':
          ?pulumi.Input.mapOptionalInputValue<
            List<SystemTopicEventSubscriptionAdvancedFilterNumberLessThan>,
            List<Map<String, dynamic>>
          >(
            numberLessThans,
            (value) =>
                pulumi.Input.encodeList<
                  SystemTopicEventSubscriptionAdvancedFilterNumberLessThan,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'numberNotInRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<SystemTopicEventSubscriptionAdvancedFilterNumberNotInRange>,
            List<Map<String, dynamic>>
          >(
            numberNotInRanges,
            (value) =>
                pulumi.Input.encodeList<
                  SystemTopicEventSubscriptionAdvancedFilterNumberNotInRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'numberNotIns':
          ?pulumi.Input.mapOptionalInputValue<
            List<SystemTopicEventSubscriptionAdvancedFilterNumberNotIn>,
            List<Map<String, dynamic>>
          >(
            numberNotIns,
            (value) =>
                pulumi.Input.encodeList<
                  SystemTopicEventSubscriptionAdvancedFilterNumberNotIn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stringBeginsWiths':
          ?pulumi.Input.mapOptionalInputValue<
            List<SystemTopicEventSubscriptionAdvancedFilterStringBeginsWith>,
            List<Map<String, dynamic>>
          >(
            stringBeginsWiths,
            (value) =>
                pulumi.Input.encodeList<
                  SystemTopicEventSubscriptionAdvancedFilterStringBeginsWith,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stringContains':
          ?pulumi.Input.mapOptionalInputValue<
            List<SystemTopicEventSubscriptionAdvancedFilterStringContain>,
            List<Map<String, dynamic>>
          >(
            stringContains,
            (value) =>
                pulumi.Input.encodeList<
                  SystemTopicEventSubscriptionAdvancedFilterStringContain,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stringEndsWiths':
          ?pulumi.Input.mapOptionalInputValue<
            List<SystemTopicEventSubscriptionAdvancedFilterStringEndsWith>,
            List<Map<String, dynamic>>
          >(
            stringEndsWiths,
            (value) =>
                pulumi.Input.encodeList<
                  SystemTopicEventSubscriptionAdvancedFilterStringEndsWith,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stringIns':
          ?pulumi.Input.mapOptionalInputValue<
            List<SystemTopicEventSubscriptionAdvancedFilterStringIn>,
            List<Map<String, dynamic>>
          >(
            stringIns,
            (value) =>
                pulumi.Input.encodeList<
                  SystemTopicEventSubscriptionAdvancedFilterStringIn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stringNotBeginsWiths':
          ?pulumi.Input.mapOptionalInputValue<
            List<SystemTopicEventSubscriptionAdvancedFilterStringNotBeginsWith>,
            List<Map<String, dynamic>>
          >(
            stringNotBeginsWiths,
            (value) =>
                pulumi.Input.encodeList<
                  SystemTopicEventSubscriptionAdvancedFilterStringNotBeginsWith,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stringNotContains':
          ?pulumi.Input.mapOptionalInputValue<
            List<SystemTopicEventSubscriptionAdvancedFilterStringNotContain>,
            List<Map<String, dynamic>>
          >(
            stringNotContains,
            (value) =>
                pulumi.Input.encodeList<
                  SystemTopicEventSubscriptionAdvancedFilterStringNotContain,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stringNotEndsWiths':
          ?pulumi.Input.mapOptionalInputValue<
            List<SystemTopicEventSubscriptionAdvancedFilterStringNotEndsWith>,
            List<Map<String, dynamic>>
          >(
            stringNotEndsWiths,
            (value) =>
                pulumi.Input.encodeList<
                  SystemTopicEventSubscriptionAdvancedFilterStringNotEndsWith,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stringNotIns':
          ?pulumi.Input.mapOptionalInputValue<
            List<SystemTopicEventSubscriptionAdvancedFilterStringNotIn>,
            List<Map<String, dynamic>>
          >(
            stringNotIns,
            (value) =>
                pulumi.Input.encodeList<
                  SystemTopicEventSubscriptionAdvancedFilterStringNotIn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      boolEquals: pulumi.decodeOptionalInput(
        map['boolEquals'],
        (value) => pulumi.decodeObjectList(
          value,
          SystemTopicEventSubscriptionAdvancedFilterBoolEqual.fromMap,
        ),
      ),
      isNotNulls: pulumi.decodeOptionalInput(
        map['isNotNulls'],
        (value) => pulumi.decodeObjectList(
          value,
          SystemTopicEventSubscriptionAdvancedFilterIsNotNull.fromMap,
        ),
      ),
      isNullOrUndefineds: pulumi.decodeOptionalInput(
        map['isNullOrUndefineds'],
        (value) => pulumi.decodeObjectList(
          value,
          SystemTopicEventSubscriptionAdvancedFilterIsNullOrUndefined.fromMap,
        ),
      ),
      numberGreaterThanOrEquals: pulumi.decodeOptionalInput(
        map['numberGreaterThanOrEquals'],
        (value) => pulumi.decodeObjectList(
          value,
          SystemTopicEventSubscriptionAdvancedFilterNumberGreaterThanOrEqual
              .fromMap,
        ),
      ),
      numberGreaterThans: pulumi.decodeOptionalInput(
        map['numberGreaterThans'],
        (value) => pulumi.decodeObjectList(
          value,
          SystemTopicEventSubscriptionAdvancedFilterNumberGreaterThan.fromMap,
        ),
      ),
      numberInRanges: pulumi.decodeOptionalInput(
        map['numberInRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          SystemTopicEventSubscriptionAdvancedFilterNumberInRange.fromMap,
        ),
      ),
      numberIns: pulumi.decodeOptionalInput(
        map['numberIns'],
        (value) => pulumi.decodeObjectList(
          value,
          SystemTopicEventSubscriptionAdvancedFilterNumberIn.fromMap,
        ),
      ),
      numberLessThanOrEquals: pulumi.decodeOptionalInput(
        map['numberLessThanOrEquals'],
        (value) => pulumi.decodeObjectList(
          value,
          SystemTopicEventSubscriptionAdvancedFilterNumberLessThanOrEqual
              .fromMap,
        ),
      ),
      numberLessThans: pulumi.decodeOptionalInput(
        map['numberLessThans'],
        (value) => pulumi.decodeObjectList(
          value,
          SystemTopicEventSubscriptionAdvancedFilterNumberLessThan.fromMap,
        ),
      ),
      numberNotInRanges: pulumi.decodeOptionalInput(
        map['numberNotInRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          SystemTopicEventSubscriptionAdvancedFilterNumberNotInRange.fromMap,
        ),
      ),
      numberNotIns: pulumi.decodeOptionalInput(
        map['numberNotIns'],
        (value) => pulumi.decodeObjectList(
          value,
          SystemTopicEventSubscriptionAdvancedFilterNumberNotIn.fromMap,
        ),
      ),
      stringBeginsWiths: pulumi.decodeOptionalInput(
        map['stringBeginsWiths'],
        (value) => pulumi.decodeObjectList(
          value,
          SystemTopicEventSubscriptionAdvancedFilterStringBeginsWith.fromMap,
        ),
      ),
      stringContains: pulumi.decodeOptionalInput(
        map['stringContains'],
        (value) => pulumi.decodeObjectList(
          value,
          SystemTopicEventSubscriptionAdvancedFilterStringContain.fromMap,
        ),
      ),
      stringEndsWiths: pulumi.decodeOptionalInput(
        map['stringEndsWiths'],
        (value) => pulumi.decodeObjectList(
          value,
          SystemTopicEventSubscriptionAdvancedFilterStringEndsWith.fromMap,
        ),
      ),
      stringIns: pulumi.decodeOptionalInput(
        map['stringIns'],
        (value) => pulumi.decodeObjectList(
          value,
          SystemTopicEventSubscriptionAdvancedFilterStringIn.fromMap,
        ),
      ),
      stringNotBeginsWiths: pulumi.decodeOptionalInput(
        map['stringNotBeginsWiths'],
        (value) => pulumi.decodeObjectList(
          value,
          SystemTopicEventSubscriptionAdvancedFilterStringNotBeginsWith.fromMap,
        ),
      ),
      stringNotContains: pulumi.decodeOptionalInput(
        map['stringNotContains'],
        (value) => pulumi.decodeObjectList(
          value,
          SystemTopicEventSubscriptionAdvancedFilterStringNotContain.fromMap,
        ),
      ),
      stringNotEndsWiths: pulumi.decodeOptionalInput(
        map['stringNotEndsWiths'],
        (value) => pulumi.decodeObjectList(
          value,
          SystemTopicEventSubscriptionAdvancedFilterStringNotEndsWith.fromMap,
        ),
      ),
      stringNotIns: pulumi.decodeOptionalInput(
        map['stringNotIns'],
        (value) => pulumi.decodeObjectList(
          value,
          SystemTopicEventSubscriptionAdvancedFilterStringNotIn.fromMap,
        ),
      ),
    );
  }
}
