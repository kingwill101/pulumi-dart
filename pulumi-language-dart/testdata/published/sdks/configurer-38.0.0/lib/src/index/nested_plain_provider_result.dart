// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by nestedPlainProvider.
class const NestedPlainProviderResult({
  final pulumi.ProviderResource? provider,
  final int? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provider': ?provider,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provider: pulumi.decodeOptional(map['provider'], (value) => value as pulumi.ProviderResource),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeInt),
    );
  }
}
