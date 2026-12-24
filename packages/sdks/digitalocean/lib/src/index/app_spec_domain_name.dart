// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppSpecDomainName({
  /// The hostname for the domain.
  required final pulumi.Input<String> name,

  /// The domain type, which can be one of the following:
  /// - `DEFAULT`: The default .ondigitalocean.app domain assigned to this app.
  /// - `PRIMARY`: The primary domain for this app that is displayed as the default in the control panel, used in bindable environment variables, and any other places that reference an app's live URL. Only one domain may be set as primary.
  /// - `ALIAS`: A non-primary domain.
  final pulumi.Input<String?>? type,

  /// A boolean indicating whether the domain includes all sub-domains, in addition to the given domain.
  final pulumi.Input<bool?>? wildcard,

  /// If the domain uses DigitalOcean DNS and you would like App Platform to automatically manage it for you, set this to the name of the domain on your account.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'type': ?type,
      'wildcard': ?wildcard,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      wildcard: pulumi.decodeOptionalInput(map['wildcard'], pulumi.decodeBool),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
