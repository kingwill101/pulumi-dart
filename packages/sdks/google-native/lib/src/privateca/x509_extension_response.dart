// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'object_id_response.dart';

/// An X509Extension specifies an X.509 extension, which may be used in different parts of X.509 objects like certificates, CSRs, and CRLs.
class const X509ExtensionResponse({
  /// Optional. Indicates whether or not this extension is critical (i.e., if the client does not know how to handle this extension, the client should consider this to be an error).
  required final pulumi.Input<bool> critical,

  /// The OID for this X.509 extension.
  required final pulumi.Input<ObjectIdResponse> objectId,

  /// The value of this X.509 extension.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'critical': critical,
      'objectId':
          pulumi.Input.mapInputValue<ObjectIdResponse, Map<String, dynamic>>(
            objectId,
            (value) => value.toMap(),
          ),
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      critical: pulumi.decodeInput(map['critical'], pulumi.decodeBool),
      objectId: pulumi.decodeObjectInput(
        map['objectId'],
        ObjectIdResponse.fromMap,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
