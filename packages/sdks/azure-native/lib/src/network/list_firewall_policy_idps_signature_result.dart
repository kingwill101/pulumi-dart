// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'single_query_result_response.dart';

/// Result data returned by listFirewallPolicyIdpsSignature.
class const ListFirewallPolicyIdpsSignatureResult({
  /// Number of total records matching the query.
  final double? matchingRecordsCount,

  /// Array containing the results of the query
  final List<SingleQueryResultResponse>? signatures,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchingRecordsCount': ?matchingRecordsCount,
      'signatures': ?switch (signatures) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SingleQueryResultResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchingRecordsCount: pulumi.decodeOptional(
        map['matchingRecordsCount'],
        pulumi.decodeNumber,
      ),
      signatures: pulumi.decodeOptional(
        map['signatures'],
        (value) =>
            pulumi.decodeObjectList(value, SingleQueryResultResponse.fromMap),
      ),
    );
  }
}
