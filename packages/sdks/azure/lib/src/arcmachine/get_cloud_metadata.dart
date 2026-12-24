// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCloudMetadata({
  /// Specifies the cloud provider. For example `Azure`, `AWS` and `GCP`.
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
