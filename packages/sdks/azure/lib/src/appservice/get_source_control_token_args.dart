// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_get_source_control_token_get_source_control_token_args_doc}
/// Arguments for getSourceControlToken.
/// {@endtemplate}
/// {@macro pulumi_appservice_get_source_control_token_get_source_control_token_args_doc}
class const GetSourceControlTokenArgs({
  /// The Token type. Possible values include `Bitbucket`, `Dropbox`, `Github`, and `OneDrive`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(type: pulumi.decodeInput(map['type'], pulumi.decodeString));
  }
}
