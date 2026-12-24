// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEmailSecurityTrustedDomainsFilter({
  /// The sorting direction.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Filter to show only recently registered domains that are trusted to prevent triggering Suspicious or Malicious dispositions.
  final pulumi.Input<bool?>? isRecent,

  /// Filter to show only proximity domains (partner or approved domains with similar spelling to connected domains) that prevent Spoof dispositions.
  final pulumi.Input<bool?>? isSimilarity,

  /// Field to sort by.
  /// Available values: "pattern", "createdAt".
  final pulumi.Input<String?>? order,
  final pulumi.Input<String?>? pattern,

  /// Search term for filtering records. Behavior may change.
  final pulumi.Input<String?>? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': ?direction,
      'isRecent': ?isRecent,
      'isSimilarity': ?isSimilarity,
      'order': ?order,
      'pattern': ?pattern,
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      isRecent: pulumi.decodeOptionalInput(map['isRecent'], pulumi.decodeBool),
      isSimilarity: pulumi.decodeOptionalInput(
        map['isSimilarity'],
        pulumi.decodeBool,
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      pattern: pulumi.decodeOptionalInput(map['pattern'], pulumi.decodeString),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
    );
  }
}
