// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetListItemsResultRedirect({
  required final pulumi.Input<bool> includeSubdomains,
  required final pulumi.Input<bool> preservePathSuffix,
  required final pulumi.Input<bool> preserveQueryString,
  required final pulumi.Input<String> sourceUrl,

  /// Available values: 301, 302, 307, 308.
  required final pulumi.Input<int> statusCode,
  required final pulumi.Input<bool> subpathMatching,
  required final pulumi.Input<String> targetUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'includeSubdomains': includeSubdomains,
      'preservePathSuffix': preservePathSuffix,
      'preserveQueryString': preserveQueryString,
      'sourceUrl': sourceUrl,
      'statusCode': statusCode,
      'subpathMatching': subpathMatching,
      'targetUrl': targetUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      includeSubdomains: pulumi.decodeInput(
        map['includeSubdomains'],
        pulumi.decodeBool,
      ),
      preservePathSuffix: pulumi.decodeInput(
        map['preservePathSuffix'],
        pulumi.decodeBool,
      ),
      preserveQueryString: pulumi.decodeInput(
        map['preserveQueryString'],
        pulumi.decodeBool,
      ),
      sourceUrl: pulumi.decodeInput(map['sourceUrl'], pulumi.decodeString),
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeInt),
      subpathMatching: pulumi.decodeInput(
        map['subpathMatching'],
        pulumi.decodeBool,
      ),
      targetUrl: pulumi.decodeInput(map['targetUrl'], pulumi.decodeString),
    );
  }
}
