// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_source_control_token_source_control_token_args_doc}
/// The set of arguments for SourceControlToken.
/// {@endtemplate}
/// {@macro pulumi_appservice_source_control_token_source_control_token_args_doc}
class const SourceControlTokenArgs({
  /// The Access Token.
  required final pulumi.Input<String> token,

  /// The Access Token Secret.
  ///
  /// &gt; **Note:** The token used for deploying App Service needs the following permissions: `repo` and `workflow`.
  final pulumi.Input<String?>? tokenSecret,

  /// The Token type. Possible values include `Bitbucket`, `Dropbox`, `Github`, and `OneDrive`.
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
