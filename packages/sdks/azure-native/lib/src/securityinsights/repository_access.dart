// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Credentials to access repository.
class const RepositoryAccess({
  /// OAuth ClientId. Required when `kind` is `OAuth`
  final pulumi.Input<String?>? clientId,

  /// OAuth Code. Required when `kind` is `OAuth`
  final pulumi.Input<String?>? code,

  /// Application installation ID. Required when `kind` is `App`. Supported by `GitHub` only.
  final pulumi.Input<String?>? installationId,

  /// The kind of repository access credentials
  required final pulumi.Input<dynamic> kind,

  /// OAuth State. Required when `kind` is `OAuth`
  final pulumi.Input<String?>? state,

  /// Personal Access Token. Required when `kind` is `PAT`
  final pulumi.Input<String?>? token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'code': ?code,
      'installationId': ?installationId,
      'kind': kind,
      'state': ?state,
      'token': ?token,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      installationId: pulumi.decodeOptionalInput(
        map['installationId'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], (value) => value),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
    );
  }
}
