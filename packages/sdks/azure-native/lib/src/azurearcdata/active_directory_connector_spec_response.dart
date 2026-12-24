// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'active_directory_connector_dnsdetails_response.dart';
import 'active_directory_connector_domain_details_response.dart';

/// The specifications of the AD Kubernetes resource.
class const ActiveDirectoryConnectorSpecResponse({
  /// null
  required final pulumi.Input<ActiveDirectoryConnectorDomainDetailsResponse>
  activeDirectory,

  /// null
  required final pulumi.Input<ActiveDirectoryConnectorDNSDetailsResponse> dns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectory':
          pulumi.Input.mapInputValue<
            ActiveDirectoryConnectorDomainDetailsResponse,
            Map<String, dynamic>
          >(activeDirectory, (value) => value.toMap()),
      'dns':
          pulumi.Input.mapInputValue<
            ActiveDirectoryConnectorDNSDetailsResponse,
            Map<String, dynamic>
          >(dns, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectory: pulumi.decodeObjectInput(
        map['activeDirectory'],
        ActiveDirectoryConnectorDomainDetailsResponse.fromMap,
      ),
      dns: pulumi.decodeObjectInput(
        map['dns'],
        ActiveDirectoryConnectorDNSDetailsResponse.fromMap,
      ),
    );
  }
}
