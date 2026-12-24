// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devhub_get_git_hub_oauth_args_doc}
/// Arguments for getGitHubOAuth.
/// {@endtemplate}
/// {@macro pulumi_devhub_get_git_hub_oauth_args_doc}
class const GetGitHubOAuthArgs({
  /// The name of Azure region.
  required final pulumi.Input<String> location,

  /// The URL the client will redirect to on successful authentication. If empty, no redirect will occur.
  final pulumi.Input<String?>? redirectUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'location': location, 'redirectUrl': ?redirectUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      redirectUrl: pulumi.decodeOptionalInput(
        map['redirectUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
