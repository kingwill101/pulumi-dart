// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_applications_result_saas_app_custom_attribute_source.dart';

class const GetZeroTrustAccessApplicationsResultSaasAppCustomAttribute({
  /// The SAML FriendlyName of the attribute.
  required final pulumi.Input<String> friendlyName,

  /// The name of the attribute.
  required final pulumi.Input<String> name,

  /// A globally unique name for an identity or service provider.
  /// Available values: "urn:oasis:names:tc:SAML:2.0:attrname-format:unspecified", "urn:oasis:names:tc:SAML:2.0:attrname-format:basic", "urn:oasis:names:tc:SAML:2.0:attrname-format:uri".
  required final pulumi.Input<String> nameFormat,

  /// If the attribute is required when building a SAML assertion.
  required final pulumi.Input<bool> required,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultSaasAppCustomAttributeSource
  >
  source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'friendlyName': friendlyName,
      'name': name,
      'nameFormat': nameFormat,
      'required': required,
      'source':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultSaasAppCustomAttributeSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      friendlyName: pulumi.decodeInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nameFormat: pulumi.decodeInput(map['nameFormat'], pulumi.decodeString),
      required: pulumi.decodeInput(map['required'], pulumi.decodeBool),
      source: pulumi.decodeObjectInput(
        map['source'],
        GetZeroTrustAccessApplicationsResultSaasAppCustomAttributeSource
            .fromMap,
      ),
    );
  }
}
