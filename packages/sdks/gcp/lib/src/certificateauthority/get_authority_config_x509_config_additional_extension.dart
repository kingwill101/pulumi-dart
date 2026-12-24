// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_authority_config_x509_config_additional_extension_object_id.dart';

class const GetAuthorityConfigX509ConfigAdditionalExtension({
  /// Indicates whether or not this extension is critical (i.e., if the client does not know how to
  /// handle this extension, the client should consider this to be an error).
  required final pulumi.Input<bool> critical,

  /// Describes values that are relevant in a CA certificate.
  required final pulumi.Input<
    List<GetAuthorityConfigX509ConfigAdditionalExtensionObjectId>
  >
  objectIds,

  /// The value of this X.509 extension. A base64-encoded string.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'critical': critical,
      'objectIds':
          pulumi.Input.mapInputValue<
            List<GetAuthorityConfigX509ConfigAdditionalExtensionObjectId>,
            List<Map<String, dynamic>>
          >(
            objectIds,
            (value) =>
                pulumi.Input.encodeList<
                  GetAuthorityConfigX509ConfigAdditionalExtensionObjectId,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      critical: pulumi.decodeInput(map['critical'], pulumi.decodeBool),
      objectIds: pulumi.decodeInput(
        map['objectIds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAuthorityConfigX509ConfigAdditionalExtensionObjectId.fromMap,
        ),
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
