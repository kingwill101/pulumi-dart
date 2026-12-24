// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Criteria to limit import of WSDL to a subset of the document.
class const ApiCreateOrUpdatePropertiesWsdlSelector({
  /// Name of endpoint(port) to import from WSDL
  final pulumi.Input<String?>? wsdlEndpointName,

  /// Name of service to import from WSDL
  final pulumi.Input<String?>? wsdlServiceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'wsdlEndpointName': ?wsdlEndpointName,
      'wsdlServiceName': ?wsdlServiceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      wsdlEndpointName: pulumi.decodeOptionalInput(
        map['wsdlEndpointName'],
        pulumi.decodeString,
      ),
      wsdlServiceName: pulumi.decodeOptionalInput(
        map['wsdlServiceName'],
        pulumi.decodeString,
      ),
    );
  }
}
