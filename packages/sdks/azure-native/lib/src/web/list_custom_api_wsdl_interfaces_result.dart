// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'wsdl_service_response.dart';

/// Result data returned by listCustomApiWsdlInterfaces.
class const ListCustomApiWsdlInterfacesResult({
  /// Collection of WSDL interfaces
  final List<WsdlServiceResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<WsdlServiceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(value, WsdlServiceResponse.fromMap),
      ),
    );
  }
}
