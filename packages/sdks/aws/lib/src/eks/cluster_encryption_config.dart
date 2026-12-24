// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_encryption_config_provider.dart';

class const ClusterEncryptionConfig({
  /// Configuration block with provider for encryption. Detailed below.
  required final pulumi.Input<ClusterEncryptionConfigProvider> provider,

  /// List of strings with resources to be encrypted. Valid values: `secrets`.
  required final pulumi.Input<List<String>> resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provider':
          pulumi.Input.mapInputValue<
            ClusterEncryptionConfigProvider,
            Map<String, dynamic>
          >(provider, (value) => value.toMap()),
      'resources': resources,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provider: pulumi.decodeObjectInput(
        map['provider'],
        ClusterEncryptionConfigProvider.fromMap,
      ),
      resources: pulumi.decodeInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
