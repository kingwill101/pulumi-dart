// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_applications_result_saas_app_custom_attribute_source_name_by_idp.dart';

class const GetZeroTrustAccessApplicationsResultSaasAppCustomAttributeSource({
  /// The name of the IdP attribute.
  required final pulumi.Input<String> name,

  /// A mapping from IdP ID to attribute name.
  required final pulumi.Input<
    List<
      GetZeroTrustAccessApplicationsResultSaasAppCustomAttributeSourceNameByIdp
    >
  >
  nameByIdps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'nameByIdps':
          pulumi.Input.mapInputValue<
            List<
              GetZeroTrustAccessApplicationsResultSaasAppCustomAttributeSourceNameByIdp
            >,
            List<Map<String, dynamic>>
          >(
            nameByIdps,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessApplicationsResultSaasAppCustomAttributeSourceNameByIdp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nameByIdps: pulumi.decodeInput(
        map['nameByIdps'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessApplicationsResultSaasAppCustomAttributeSourceNameByIdp
              .fromMap,
        ),
      ),
    );
  }
}
