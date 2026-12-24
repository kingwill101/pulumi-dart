// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'active_directory_connector_dnsdetails.dart';
import 'active_directory_connector_domain_details.dart';

/// The specifications of the AD Kubernetes resource.
class const ActiveDirectoryConnectorSpec({
  /// null
  required final pulumi.Input<ActiveDirectoryConnectorDomainDetails>
  activeDirectory,

  /// null
  required final pulumi.Input<ActiveDirectoryConnectorDNSDetails> dns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDirectory':
          pulumi.Input.mapInputValue<
            ActiveDirectoryConnectorDomainDetails,
            Map<String, dynamic>
          >(activeDirectory, (value) => value.toMap()),
      'dns':
          pulumi.Input.mapInputValue<
            ActiveDirectoryConnectorDNSDetails,
            Map<String, dynamic>
          >(dns, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDirectory: pulumi.decodeObjectInput(
        map['activeDirectory'],
        ActiveDirectoryConnectorDomainDetails.fromMap,
      ),
      dns: pulumi.decodeObjectInput(
        map['dns'],
        ActiveDirectoryConnectorDNSDetails.fromMap,
      ),
    );
  }
}
