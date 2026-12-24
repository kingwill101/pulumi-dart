// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetListItemsResultHostname({
  /// Only applies to wildcard hostnames (e.g., *.example.com). When true (default), the rule blocks only subdomains. When false, the rule blocks both the root domain and subdomains.
  required final pulumi.Input<bool> excludeExactHostname,
  required final pulumi.Input<String> urlHostname,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeExactHostname': excludeExactHostname,
      'urlHostname': urlHostname,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeExactHostname: pulumi.decodeInput(
        map['excludeExactHostname'],
        pulumi.decodeBool,
      ),
      urlHostname: pulumi.decodeInput(map['urlHostname'], pulumi.decodeString),
    );
  }
}
