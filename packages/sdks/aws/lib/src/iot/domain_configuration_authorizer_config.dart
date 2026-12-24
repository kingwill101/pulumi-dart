// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainConfigurationAuthorizerConfig({
  /// A Boolean that specifies whether the domain configuration's authorization service can be overridden.
  final pulumi.Input<bool?>? allowAuthorizerOverride,

  /// The name of the authorization service for a domain configuration.
  final pulumi.Input<String?>? defaultAuthorizerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAuthorizerOverride': ?allowAuthorizerOverride,
      'defaultAuthorizerName': ?defaultAuthorizerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAuthorizerOverride: pulumi.decodeOptionalInput(
        map['allowAuthorizerOverride'],
        pulumi.decodeBool,
      ),
      defaultAuthorizerName: pulumi.decodeOptionalInput(
        map['defaultAuthorizerName'],
        pulumi.decodeString,
      ),
    );
  }
}
