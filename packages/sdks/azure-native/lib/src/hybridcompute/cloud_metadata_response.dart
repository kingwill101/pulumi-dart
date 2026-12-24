// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The metadata of the cloud environment (Azure/GCP/AWS/OCI...).
class const CloudMetadataResponse({
  /// Specifies the cloud provider (Azure/AWS/GCP...).
  required final pulumi.Input<String> provider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'provider': provider};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provider: pulumi.decodeInput(map['provider'], pulumi.decodeString),
    );
  }
}
