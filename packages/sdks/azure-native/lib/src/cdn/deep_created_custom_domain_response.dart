// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Custom domains created on the CDN endpoint.
class const DeepCreatedCustomDomainResponse({
  /// The host name of the custom domain. Must be a domain name.
  required final pulumi.Input<String> hostName,

  /// Custom domain name.
  required final pulumi.Input<String> name,

  /// Special validation or data may be required when delivering CDN to some regions due to local compliance reasons. E.g. ICP license number of a custom domain is required to deliver content in China.
  final pulumi.Input<String?>? validationData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostName': hostName,
      'name': name,
      'validationData': ?validationData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      validationData: pulumi.decodeOptionalInput(
        map['validationData'],
        pulumi.decodeString,
      ),
    );
  }
}
