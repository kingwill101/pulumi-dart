// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providers_provider_args_doc}
/// The set of arguments for Provider.
/// {@endtemplate}
/// {@macro pulumi_providers_provider_args_doc}
class const ProviderArgs({
  /// The Hetzner Cloud API endpoint, can be used to override the default API Endpoint https://api.hetzner.cloud/v1.
  final pulumi.Input<String?>? endpoint,

  /// The Hetzner API endpoint, can be used to override the default API Endpoint https://api.hetzner.com/v1.
  final pulumi.Input<String?>? endpointHetzner,

  /// The type of function to be used during the polling.
  final pulumi.Input<String?>? pollFunction,

  /// The interval at which actions are polled by the client. Default `500ms`. Increase this interval if you run into rate limiting errors.
  final pulumi.Input<String?>? pollInterval,

  /// The Hetzner Cloud API token, can also be specified with the HCLOUD_TOKEN environment variable.
  final pulumi.Input<String?>? token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': ?endpoint,
      'endpointHetzner': ?endpointHetzner,
      'pollFunction': ?pollFunction,
      'pollInterval': ?pollInterval,
      'token': ?token,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      endpointHetzner: pulumi.decodeOptionalInput(
        map['endpointHetzner'],
        pulumi.decodeString,
      ),
      pollFunction: pulumi.decodeOptionalInput(
        map['pollFunction'],
        pulumi.decodeString,
      ),
      pollInterval: pulumi.decodeOptionalInput(
        map['pollInterval'],
        pulumi.decodeString,
      ),
      token: pulumi.decodeOptionalInput(map['token'], pulumi.decodeString),
    );
  }
}
