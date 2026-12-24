// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_providers_provider_args_doc}
/// The set of arguments for Provider.
/// {@endtemplate}
/// {@macro pulumi_providers_provider_args_doc}
class ProviderArgs {
  final pulumi.Input<String?>? authenticationPlugin;
  final pulumi.Input<String?>? endpoint;
  final pulumi.Input<int?>? maxConnLifetimeSec;
  final pulumi.Input<int?>? maxOpenConns;
  final pulumi.Input<String?>? password;
  final pulumi.Input<String?>? proxy;
  final pulumi.Input<String?>? tls;
  final pulumi.Input<String?>? username;

  /// Creates a new [ProviderArgs].
  /// [authenticationPlugin] Optional.
  /// [endpoint] Optional.
  /// [maxConnLifetimeSec] Optional.
  /// [maxOpenConns] Optional.
  /// [password] Optional.
  /// [proxy] Optional.
  /// [tls] Optional.
  /// [username] Optional.
  new({
    this.authenticationPlugin,
    this.endpoint,
    this.maxConnLifetimeSec,
    this.maxOpenConns,
    this.password,
    this.proxy,
    pulumi.Input<String?>? tls,
    this.username,
  }) : tls = tls ?? pulumi.Input.fromValue('false');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationPlugin': ?authenticationPlugin,
      'endpoint': ?endpoint,
      'maxConnLifetimeSec': ?maxConnLifetimeSec,
      'maxOpenConns': ?maxOpenConns,
      'password': ?password,
      'proxy': ?proxy,
      'tls': ?tls,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationPlugin: pulumi.decodeOptionalInput(
        map['authenticationPlugin'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      maxConnLifetimeSec: pulumi.decodeOptionalInput(
        map['maxConnLifetimeSec'],
        pulumi.decodeInt,
      ),
      maxOpenConns: pulumi.decodeOptionalInput(
        map['maxOpenConns'],
        pulumi.decodeInt,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      proxy: pulumi.decodeOptionalInput(map['proxy'], pulumi.decodeString),
      tls: pulumi.decodeOptionalInput(map['tls'], pulumi.decodeString),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
