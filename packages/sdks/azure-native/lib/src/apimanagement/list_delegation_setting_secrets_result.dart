// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listDelegationSettingSecrets.
class const ListDelegationSettingSecretsResult({
  /// This is secret value of the validation key in portal settings.
  final String? validationKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'validationKey': ?validationKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      validationKey: pulumi.decodeOptional(
        map['validationKey'],
        pulumi.decodeString,
      ),
    );
  }
}
