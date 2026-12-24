// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_application_saas_app_custom_attribute_source_name_by_idp.dart';

class const ZeroTrustAccessApplicationSaasAppCustomAttributeSource({
  /// The name of the IdP attribute.
  final pulumi.Input<String?>? name,

  /// A mapping from IdP ID to attribute name.
  final pulumi.Input<
    List<ZeroTrustAccessApplicationSaasAppCustomAttributeSourceNameByIdp>?
  >?
  nameByIdps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'nameByIdps':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ZeroTrustAccessApplicationSaasAppCustomAttributeSourceNameByIdp
            >,
            List<Map<String, dynamic>>
          >(
            nameByIdps,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessApplicationSaasAppCustomAttributeSourceNameByIdp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nameByIdps: pulumi.decodeOptionalInput(
        map['nameByIdps'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessApplicationSaasAppCustomAttributeSourceNameByIdp
              .fromMap,
        ),
      ),
    );
  }
}
