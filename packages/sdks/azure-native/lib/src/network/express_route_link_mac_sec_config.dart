// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ExpressRouteLink Mac Security Configuration.
class const ExpressRouteLinkMacSecConfig({
  /// Keyvault Secret Identifier URL containing Mac security CAK key.
  final pulumi.Input<String?>? cakSecretIdentifier,

  /// Mac security cipher.
  final pulumi.Input<dynamic>? cipher,

  /// Keyvault Secret Identifier URL containing Mac security CKN key.
  final pulumi.Input<String?>? cknSecretIdentifier,

  /// Sci mode enabled/disabled.
  final pulumi.Input<dynamic>? sciState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cakSecretIdentifier': ?cakSecretIdentifier,
      'cipher': ?cipher,
      'cknSecretIdentifier': ?cknSecretIdentifier,
      'sciState': ?sciState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cakSecretIdentifier: pulumi.decodeOptionalInput(
        map['cakSecretIdentifier'],
        pulumi.decodeString,
      ),
      cipher: pulumi.decodeOptionalInput(map['cipher'], (value) => value),
      cknSecretIdentifier: pulumi.decodeOptionalInput(
        map['cknSecretIdentifier'],
        pulumi.decodeString,
      ),
      sciState: pulumi.decodeOptionalInput(map['sciState'], (value) => value),
    );
  }
}
