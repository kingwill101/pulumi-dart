// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_tokens_personal_token_args_doc}
/// The set of arguments for PersonalToken.
/// {@endtemplate}
/// {@macro pulumi_api_tokens_personal_token_args_doc}
class const PersonalTokenArgs({
  /// The description
  required final pulumi.Input<String> description,

  /// The expiration time
  required final pulumi.Input<int> expires,

  /// Tracks the context that triggered token creation (e.g., redirect URL or referral source)
  final pulumi.Input<String?>? reason,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'expires': expires,
      'reason': ?reason,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      expires: pulumi.decodeInput(map['expires'], pulumi.decodeInt),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
    );
  }
}
