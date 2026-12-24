// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthProviderAuthProviderTypeParamsApiKey({
  /// Input only. The API key for this auth_provider.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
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
