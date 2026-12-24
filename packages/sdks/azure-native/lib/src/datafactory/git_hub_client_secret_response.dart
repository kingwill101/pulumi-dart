// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Client secret information for factory's bring your own app repository configuration.
class const GitHubClientSecretResponse({
  /// Bring your own app client secret AKV URL.
  final pulumi.Input<String?>? byoaSecretAkvUrl,

  /// Bring your own app client secret name in AKV.
  final pulumi.Input<String?>? byoaSecretName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'byoaSecretAkvUrl': ?byoaSecretAkvUrl,
      'byoaSecretName': ?byoaSecretName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      byoaSecretAkvUrl: pulumi.decodeOptionalInput(
        map['byoaSecretAkvUrl'],
        pulumi.decodeString,
      ),
      byoaSecretName: pulumi.decodeOptionalInput(
        map['byoaSecretName'],
        pulumi.decodeString,
      ),
    );
  }
}
