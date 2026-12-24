// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthProviderAuthProviderTypeParamsXaaAuthProviderIdTokenInput({
  /// Optional additional claims to include when fetching an ID-JAG, represented as a JSON-encoded string.
  final pulumi.Input<String?>? idJagAdditionalClaims,

  /// The resource name of the ID-JAG auth provider. Format: `projects/{{project}}/locations/{{location}}/authProviders/{{auth_provider}}`
  final pulumi.Input<String?>? idJagAuthProvider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idJagAdditionalClaims': ?idJagAdditionalClaims,
      'idJagAuthProvider': ?idJagAuthProvider,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      idJagAdditionalClaims: pulumi.decodeOptionalInput(
        map['idJagAdditionalClaims'],
        pulumi.decodeString,
      ),
      idJagAuthProvider: pulumi.decodeOptionalInput(
        map['idJagAuthProvider'],
        pulumi.decodeString,
      ),
    );
  }
}
