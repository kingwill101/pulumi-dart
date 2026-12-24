// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'provider.dart';

/// Definition of EncryptionConfig
class const EncryptionConfig({
  /// &lt;p&gt;Key Management Service (KMS) key. Either the ARN or the alias can be used.&lt;/p&gt;
  final pulumi.Input<Provider?>? provider,

  /// &lt;p&gt;Specifies the resources to be encrypted. The only supported value is &lt;code&gt;secrets&lt;/code&gt;.&lt;/p&gt;
  final pulumi.Input<List<String>?>? resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provider':
          ?pulumi.Input.mapOptionalInputValue<Provider, Map<String, dynamic>>(
            provider,
            (value) => value.toMap(),
          ),
      'resources': ?resources,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provider: pulumi.decodeOptionalObjectInput(
        map['provider'],
        Provider.fromMap,
      ),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
