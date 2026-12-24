// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'provider_response.dart';

/// Definition of EncryptionConfig
class const EncryptionConfigResponse({
  /// &lt;p&gt;Key Management Service (KMS) key. Either the ARN or the alias can be used.&lt;/p&gt;
  final pulumi.Input<ProviderResponse?>? provider,

  /// &lt;p&gt;Specifies the resources to be encrypted. The only supported value is &lt;code&gt;secrets&lt;/code&gt;.&lt;/p&gt;
  final pulumi.Input<List<String>?>? resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provider':
          ?pulumi.Input.mapOptionalInputValue<
            ProviderResponse,
            Map<String, dynamic>
          >(provider, (value) => value.toMap()),
      'resources': ?resources,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provider: pulumi.decodeOptionalObjectInput(
        map['provider'],
        ProviderResponse.fromMap,
      ),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
