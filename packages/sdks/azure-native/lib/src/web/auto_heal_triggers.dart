// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'requests_based_trigger.dart';
import 'slow_requests_based_trigger.dart';
import 'status_codes_based_trigger.dart';
import 'status_codes_range_based_trigger.dart';

/// Triggers for auto-heal.
class const AutoHealTriggers({
  /// A rule based on private bytes.
  final pulumi.Input<int?>? privateBytesInKB,

  /// A rule based on total requests.
  final pulumi.Input<RequestsBasedTrigger?>? requests,

  /// A rule based on request execution time.
  final pulumi.Input<SlowRequestsBasedTrigger?>? slowRequests,

  /// A rule based on multiple Slow Requests Rule with path
  final pulumi.Input<List<SlowRequestsBasedTrigger>?>? slowRequestsWithPath,

  /// A rule based on status codes.
  final pulumi.Input<List<StatusCodesBasedTrigger>?>? statusCodes,

  /// A rule based on status codes ranges.
  final pulumi.Input<List<StatusCodesRangeBasedTrigger>?>? statusCodesRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateBytesInKB': ?privateBytesInKB,
      'requests':
          ?pulumi.Input.mapOptionalInputValue<
            RequestsBasedTrigger,
            Map<String, dynamic>
          >(requests, (value) => value.toMap()),
      'slowRequests':
          ?pulumi.Input.mapOptionalInputValue<
            SlowRequestsBasedTrigger,
            Map<String, dynamic>
          >(slowRequests, (value) => value.toMap()),
      'slowRequestsWithPath':
          ?pulumi.Input.mapOptionalInputValue<
            List<SlowRequestsBasedTrigger>,
            List<Map<String, dynamic>>
          >(
            slowRequestsWithPath,
            (value) =>
                pulumi.Input.encodeList<
                  SlowRequestsBasedTrigger,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statusCodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<StatusCodesBasedTrigger>,
            List<Map<String, dynamic>>
          >(
            statusCodes,
            (value) =>
                pulumi.Input.encodeList<
                  StatusCodesBasedTrigger,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statusCodesRange':
          ?pulumi.Input.mapOptionalInputValue<
            List<StatusCodesRangeBasedTrigger>,
            List<Map<String, dynamic>>
          >(
            statusCodesRange,
            (value) =>
                pulumi.Input.encodeList<
                  StatusCodesRangeBasedTrigger,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateBytesInKB: pulumi.decodeOptionalInput(
        map['privateBytesInKB'],
        pulumi.decodeInt,
      ),
      requests: pulumi.decodeOptionalObjectInput(
        map['requests'],
        RequestsBasedTrigger.fromMap,
      ),
      slowRequests: pulumi.decodeOptionalObjectInput(
        map['slowRequests'],
        SlowRequestsBasedTrigger.fromMap,
      ),
      slowRequestsWithPath: pulumi.decodeOptionalInput(
        map['slowRequestsWithPath'],
        (value) =>
            pulumi.decodeObjectList(value, SlowRequestsBasedTrigger.fromMap),
      ),
      statusCodes: pulumi.decodeOptionalInput(
        map['statusCodes'],
        (value) =>
            pulumi.decodeObjectList(value, StatusCodesBasedTrigger.fromMap),
      ),
      statusCodesRange: pulumi.decodeOptionalInput(
        map['statusCodesRange'],
        (value) => pulumi.decodeObjectList(
          value,
          StatusCodesRangeBasedTrigger.fromMap,
        ),
      ),
    );
  }
}
