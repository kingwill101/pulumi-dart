// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceDelegation({
  /// Should subscription requests be delegated to an external url? Defaults to `false`.
  final pulumi.Input<bool?>? subscriptionsEnabled,

  /// The delegation URL.
  final pulumi.Input<String?>? url,

  /// Should user registration requests be delegated to an external url? Defaults to `false`.
  final pulumi.Input<bool?>? userRegistrationEnabled,

  /// A base64-encoded validation key to validate, that a request is coming from Azure API Management.
  final pulumi.Input<String?>? validationKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subscriptionsEnabled': ?subscriptionsEnabled,
      'url': ?url,
      'userRegistrationEnabled': ?userRegistrationEnabled,
      'validationKey': ?validationKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subscriptionsEnabled: pulumi.decodeOptionalInput(
        map['subscriptionsEnabled'],
        pulumi.decodeBool,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      userRegistrationEnabled: pulumi.decodeOptionalInput(
        map['userRegistrationEnabled'],
        pulumi.decodeBool,
      ),
      validationKey: pulumi.decodeOptionalInput(
        map['validationKey'],
        pulumi.decodeString,
      ),
    );
  }
}
