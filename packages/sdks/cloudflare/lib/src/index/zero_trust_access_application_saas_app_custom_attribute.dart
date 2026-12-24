// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_application_saas_app_custom_attribute_source.dart';

class const ZeroTrustAccessApplicationSaasAppCustomAttribute({
  /// The SAML FriendlyName of the attribute.
  final pulumi.Input<String?>? friendlyName,

  /// The name of the attribute.
  final pulumi.Input<String?>? name,

  /// A globally unique name for an identity or service provider.
  /// Available values: "urn:oasis:names:tc:SAML:2.0:attrname-format:unspecified", "urn:oasis:names:tc:SAML:2.0:attrname-format:basic", "urn:oasis:names:tc:SAML:2.0:attrname-format:uri".
  final pulumi.Input<String?>? nameFormat,

  /// If the attribute is required when building a SAML assertion.
  final pulumi.Input<bool?>? required,
  final pulumi.Input<ZeroTrustAccessApplicationSaasAppCustomAttributeSource?>?
  source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'friendlyName': ?friendlyName,
      'name': ?name,
      'nameFormat': ?nameFormat,
      'required': ?required,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationSaasAppCustomAttributeSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nameFormat: pulumi.decodeOptionalInput(
        map['nameFormat'],
        pulumi.decodeString,
      ),
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        ZeroTrustAccessApplicationSaasAppCustomAttributeSource.fromMap,
      ),
    );
  }
}
