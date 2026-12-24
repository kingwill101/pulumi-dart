// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_browser_certificate_location.dart';

class const AgentcoreBrowserCertificate({
  /// Location from which to retrieve the certificate. See `certificate.location` below.
  required final pulumi.Input<AgentcoreBrowserCertificateLocation> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location':
          pulumi.Input.mapInputValue<
            AgentcoreBrowserCertificateLocation,
            Map<String, dynamic>
          >(location, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeObjectInput(
        map['location'],
        AgentcoreBrowserCertificateLocation.fromMap,
      ),
    );
  }
}
