// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providers_provider_args_doc}
/// The set of arguments for Provider.
/// {@endtemplate}
/// {@macro pulumi_providers_provider_args_doc}
class ProviderArgs {
  /// Access token to authenticate with Pulumi Cloud. Optional: if unset, the provider uses the `PULUMI_ACCESS_TOKEN` environment variable, then the access token of the account you're logged in to with `pulumi login`.
  final pulumi.Input<String?>? accessToken;

  /// Optional override of Pulumi Cloud API endpoint.
  final pulumi.Input<String?>? apiUrl;

  /// Creates a new [ProviderArgs].
  /// [accessToken] Access token to authenticate with Pulumi Cloud. Optional: if unset, the provider uses the `PULUMI_ACCESS_TOKEN` environment variable, then the access token of the account you're logged in to with `pulumi login`.
  /// [apiUrl] Optional override of Pulumi Cloud API endpoint.
  new({this.accessToken, pulumi.Input<String?>? apiUrl})
    : apiUrl = apiUrl ?? pulumi.Input.fromValue('https://api.pulumi.com');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accessToken': ?accessToken, 'apiUrl': ?apiUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptionalInput(
        map['accessToken'],
        pulumi.decodeString,
      ),
      apiUrl: pulumi.decodeOptionalInput(map['apiUrl'], pulumi.decodeString),
    );
  }
}
