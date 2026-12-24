// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserApiKeyResponsePropertiesResponse({
  /// The User Api Key Generated based on GenerateApiKey flag. This is applicable for non-Portal clients only.
  final pulumi.Input<String?>? apiKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiKey': ?apiKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalInput(map['apiKey'], pulumi.decodeString),
    );
  }
}
