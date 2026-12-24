// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_info_patch.dart';

/// TokenReviewStatus is the result of the token authentication request.
class const TokenReviewStatusPatch({
  /// audiences are audience identifiers chosen by the authenticator that are compatible with both the TokenReview and token. An identifier is any identifier in the intersection of the TokenReviewSpec audiences and the token's audiences. A client of the TokenReview API that sets the spec.audiences field should validate that a compatible audience identifier is returned in the status.audiences field to ensure that the TokenReview server is audience aware. If a TokenReview returns an empty status.audience field where status.authenticated is "true", the token is valid against the audience of the Kubernetes API server.
  final pulumi.Input<List<String>?>? audiences,

  /// authenticated indicates that the token was associated with a known user.
  final pulumi.Input<bool?>? authenticated,

  /// error indicates that the token couldn't be checked
  final pulumi.Input<String?>? error,

  /// user is the UserInfo associated with the provided token.
  final pulumi.Input<UserInfoPatch?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audiences': ?audiences,
      'authenticated': ?authenticated,
      'error': ?error,
      'user':
          ?pulumi.Input.mapOptionalInputValue<
            UserInfoPatch,
            Map<String, dynamic>
          >(user, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audiences: pulumi.decodeOptionalInput(
        map['audiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authenticated: pulumi.decodeOptionalInput(
        map['authenticated'],
        pulumi.decodeBool,
      ),
      error: pulumi.decodeOptionalInput(map['error'], pulumi.decodeString),
      user: pulumi.decodeOptionalObjectInput(
        map['user'],
        UserInfoPatch.fromMap,
      ),
    );
  }
}
