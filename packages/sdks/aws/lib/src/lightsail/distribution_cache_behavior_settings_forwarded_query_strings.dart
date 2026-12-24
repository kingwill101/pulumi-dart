// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionCacheBehaviorSettingsForwardedQueryStrings({
  /// Whether the distribution forwards and caches based on query strings.
  final pulumi.Input<bool?>? option,

  /// Specific query strings that the distribution forwards to the origin.
  final pulumi.Input<List<String>?>? queryStringsAllowedLists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'option': ?option,
      'queryStringsAllowedLists': ?queryStringsAllowedLists,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      option: pulumi.decodeOptionalInput(map['option'], pulumi.decodeBool),
      queryStringsAllowedLists: pulumi.decodeOptionalInput(
        map['queryStringsAllowedLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
