// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InputEndpointResponse({
  final pulumi.Input<String?>? endpointName,
  final pulumi.Input<int?>? privatePort,
  final pulumi.Input<String?>? protocol,
  final pulumi.Input<int?>? publicPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointName': ?endpointName,
      'privatePort': ?privatePort,
      'protocol': ?protocol,
      'publicPort': ?publicPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointName: pulumi.decodeOptionalInput(
        map['endpointName'],
        pulumi.decodeString,
      ),
      privatePort: pulumi.decodeOptionalInput(
        map['privatePort'],
        pulumi.decodeInt,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      publicPort: pulumi.decodeOptionalInput(
        map['publicPort'],
        pulumi.decodeInt,
      ),
    );
  }
}
