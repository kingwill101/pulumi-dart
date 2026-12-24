// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_code_interpreter_certificate_location.dart';

class const AgentcoreCodeInterpreterCertificate({
  /// Location from which to retrieve the certificate. See `certificate.location` below.
  required final pulumi.Input<AgentcoreCodeInterpreterCertificateLocation>
  location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location':
          pulumi.Input.mapInputValue<
            AgentcoreCodeInterpreterCertificateLocation,
            Map<String, dynamic>
          >(location, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeObjectInput(
        map['location'],
        AgentcoreCodeInterpreterCertificateLocation.fromMap,
      ),
    );
  }
}
