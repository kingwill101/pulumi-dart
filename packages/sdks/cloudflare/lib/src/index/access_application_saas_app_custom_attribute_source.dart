// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_application_saas_app_custom_attribute_source_name_by_idp.dart';

class const AccessApplicationSaasAppCustomAttributeSource({
  /// The name of the IdP attribute.
  final pulumi.Input<String?>? name,

  /// A mapping from IdP ID to attribute name.
  final pulumi.Input<
    List<AccessApplicationSaasAppCustomAttributeSourceNameByIdp>?
  >?
  nameByIdps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'nameByIdps':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccessApplicationSaasAppCustomAttributeSourceNameByIdp>,
            List<Map<String, dynamic>>
          >(
            nameByIdps,
            (value) =>
                pulumi.Input.encodeList<
                  AccessApplicationSaasAppCustomAttributeSourceNameByIdp,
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
          AccessApplicationSaasAppCustomAttributeSourceNameByIdp.fromMap,
        ),
      ),
    );
  }
}
