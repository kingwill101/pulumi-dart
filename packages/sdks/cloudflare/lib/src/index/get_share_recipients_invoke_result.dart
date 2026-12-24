// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_share_recipients_result.dart';

/// Result data returned by getShareRecipients.
class const GetShareRecipientsInvokeResult({
  /// Account identifier.
  final String? accountId,

  /// Include resources in the response.
  final bool? includeResources,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// The items returned by the data source
  final List<GetShareRecipientsResult>? results,

  /// Share identifier tag.
  final String? shareId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'includeResources': ?includeResources,
      'maxItems': ?maxItems,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetShareRecipientsResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'shareId': ?shareId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      includeResources: pulumi.decodeOptional(
        map['includeResources'],
        pulumi.decodeBool,
      ),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      results: pulumi.decodeOptional(
        map['results'],
        (value) =>
            pulumi.decodeObjectList(value, GetShareRecipientsResult.fromMap),
      ),
      shareId: pulumi.decodeOptional(map['shareId'], pulumi.decodeString),
    );
  }
}
