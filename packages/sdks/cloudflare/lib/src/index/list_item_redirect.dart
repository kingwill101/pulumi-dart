// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListItemRedirect({
  final pulumi.Input<bool?>? includeSubdomains,
  final pulumi.Input<bool?>? preservePathSuffix,
  final pulumi.Input<bool?>? preserveQueryString,
  required final pulumi.Input<String> sourceUrl,

  /// Available values: 301, 302, 307, 308.
  final pulumi.Input<int?>? statusCode,
  final pulumi.Input<bool?>? subpathMatching,
  required final pulumi.Input<String> targetUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeSubdomains': ?includeSubdomains,
      'preservePathSuffix': ?preservePathSuffix,
      'preserveQueryString': ?preserveQueryString,
      'sourceUrl': sourceUrl,
      'statusCode': ?statusCode,
      'subpathMatching': ?subpathMatching,
      'targetUrl': targetUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeSubdomains: pulumi.decodeOptionalInput(
        map['includeSubdomains'],
        pulumi.decodeBool,
      ),
      preservePathSuffix: pulumi.decodeOptionalInput(
        map['preservePathSuffix'],
        pulumi.decodeBool,
      ),
      preserveQueryString: pulumi.decodeOptionalInput(
        map['preserveQueryString'],
        pulumi.decodeBool,
      ),
      sourceUrl: pulumi.decodeInput(map['sourceUrl'], pulumi.decodeString),
      statusCode: pulumi.decodeOptionalInput(
        map['statusCode'],
        pulumi.decodeInt,
      ),
      subpathMatching: pulumi.decodeOptionalInput(
        map['subpathMatching'],
        pulumi.decodeBool,
      ),
      targetUrl: pulumi.decodeInput(map['targetUrl'], pulumi.decodeString),
    );
  }
}
