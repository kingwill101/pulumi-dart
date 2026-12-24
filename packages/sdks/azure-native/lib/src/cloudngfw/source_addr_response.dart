// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Address properties
class const SourceAddrResponse({
  /// special value 'any'
  final pulumi.Input<List<String>?>? cidrs,

  /// list of countries
  final pulumi.Input<List<String>?>? countries,

  /// list of feeds
  final pulumi.Input<List<String>?>? feeds,

  /// prefix list
  final pulumi.Input<List<String>?>? prefixLists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrs': ?cidrs,
      'countries': ?countries,
      'feeds': ?feeds,
      'prefixLists': ?prefixLists,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrs: pulumi.decodeOptionalInput(
        map['cidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      countries: pulumi.decodeOptionalInput(
        map['countries'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      feeds: pulumi.decodeOptionalInput(
        map['feeds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      prefixLists: pulumi.decodeOptionalInput(
        map['prefixLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
