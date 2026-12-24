// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_template_predefined_values_additional_extension_object_id.dart';

class const CertificateTemplatePredefinedValuesAdditionalExtension({
  /// Optional. Indicates whether or not this extension is critical (i.e., if the client does not know how to handle this extension, the client should consider this to be an error).
  final pulumi.Input<bool?>? critical,

  /// Required. The OID for this X.509 extension.
  /// Structure is documented below.
  required final pulumi.Input<
    CertificateTemplatePredefinedValuesAdditionalExtensionObjectId
  >
  objectId,

  /// Required. The value of this X.509 extension.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'critical': ?critical,
      'objectId':
          pulumi.Input.mapInputValue<
            CertificateTemplatePredefinedValuesAdditionalExtensionObjectId,
            Map<String, dynamic>
          >(objectId, (value) => value.toMap()),
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      critical: pulumi.decodeOptionalInput(map['critical'], pulumi.decodeBool),
      objectId: pulumi.decodeObjectInput(
        map['objectId'],
        CertificateTemplatePredefinedValuesAdditionalExtensionObjectId.fromMap,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
