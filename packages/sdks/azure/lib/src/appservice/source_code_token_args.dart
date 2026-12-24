// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_source_code_token_source_code_token_args_doc}
/// The set of arguments for SourceCodeToken.
/// {@endtemplate}
/// {@macro pulumi_appservice_source_code_token_source_code_token_args_doc}
class const SourceCodeTokenArgs({
  /// The OAuth access token.
  required final pulumi.Input<String> token,

  /// The OAuth access token secret.
  final pulumi.Input<String?>? tokenSecret,

  /// The source control type. Possible values are `BitBucket`, `Dropbox`, `GitHub` and `OneDrive`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'token': token,
      'tokenSecret': ?tokenSecret,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      token: pulumi.decodeInput(map['token'], pulumi.decodeString),
      tokenSecret: pulumi.decodeOptionalInput(
        map['tokenSecret'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
