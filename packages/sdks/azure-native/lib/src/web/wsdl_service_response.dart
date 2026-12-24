// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The service with name and endpoint names
class const WsdlServiceResponse({
  /// List of the endpoints' qualified names
  final pulumi.Input<List<String>?>? endpointQualifiedNames,

  /// The service's qualified name
  required final pulumi.Input<String> qualifiedName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointQualifiedNames': ?endpointQualifiedNames,
      'qualifiedName': qualifiedName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointQualifiedNames: pulumi.decodeOptionalInput(
        map['endpointQualifiedNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      qualifiedName: pulumi.decodeInput(
        map['qualifiedName'],
        pulumi.decodeString,
      ),
    );
  }
}
