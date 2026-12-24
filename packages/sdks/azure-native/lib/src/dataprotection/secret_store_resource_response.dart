// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Class representing a secret store resource.
class const SecretStoreResourceResponse({
  /// Gets or sets the type of secret store
  required final pulumi.Input<String> secretStoreType,

  /// Uri to get to the resource
  final pulumi.Input<String?>? uri,

  /// Gets or sets value stored in secret store resource
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretStoreType': secretStoreType,
      'uri': ?uri,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretStoreType: pulumi.decodeInput(
        map['secretStoreType'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
