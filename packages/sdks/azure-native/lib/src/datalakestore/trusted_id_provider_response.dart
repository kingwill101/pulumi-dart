// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data Lake Store trusted identity provider information.
class const TrustedIdProviderResponse({
  /// The resource identifier.
  required final pulumi.Input<String> id,

  /// The URL of this trusted identity provider.
  required final pulumi.Input<String> idProvider,

  /// The resource name.
  required final pulumi.Input<String> name,

  /// The resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'idProvider': idProvider,
      'name': name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      idProvider: pulumi.decodeInput(map['idProvider'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
