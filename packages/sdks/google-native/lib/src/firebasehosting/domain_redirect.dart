// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_redirect_type.dart';

/// Defines the behavior of a domain-level redirect. Domain redirects preserve the path of the redirect but replace the requested domain with the one specified in the redirect configuration.
class const DomainRedirect({
  /// The domain name to redirect to.
  required final pulumi.Input<String> domainName,

  /// The redirect status code.
  required final pulumi.Input<DomainRedirectType> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'type': pulumi.Input.mapInputValue<DomainRedirectType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      type: pulumi.decodeEnumInput(map['type'], DomainRedirectType.fromValue),
    );
  }
}
