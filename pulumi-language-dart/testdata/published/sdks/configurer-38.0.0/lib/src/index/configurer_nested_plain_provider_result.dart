// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by Configurer.nestedPlainProvider.
class const ConfigurerNestedPlainProviderResult({
  required final pulumi.ProviderResource provider,
  required final int value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provider': provider,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provider: map['provider'] as pulumi.ProviderResource,
      value: pulumi.decodeInt(map['value']),
    );
  }
}
