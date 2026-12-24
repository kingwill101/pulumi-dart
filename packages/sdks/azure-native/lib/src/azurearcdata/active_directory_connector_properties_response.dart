// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'active_directory_connector_spec_response.dart';
import 'active_directory_connector_status_response.dart';
import 'basic_login_information_response.dart';

/// The properties of an Active Directory connector resource
class const ActiveDirectoryConnectorPropertiesResponse({
  /// Username and password for domain service account authentication.
  final pulumi.Input<BasicLoginInformationResponse?>?
  domainServiceAccountLoginInformation,

  /// The provisioning state of the Active Directory connector resource.
  required final pulumi.Input<String> provisioningState,

  /// null
  required final pulumi.Input<ActiveDirectoryConnectorSpecResponse> spec,

  /// null
  final pulumi.Input<ActiveDirectoryConnectorStatusResponse?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainServiceAccountLoginInformation':
          ?pulumi.Input.mapOptionalInputValue<
            BasicLoginInformationResponse,
            Map<String, dynamic>
          >(domainServiceAccountLoginInformation, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'spec':
          pulumi.Input.mapInputValue<
            ActiveDirectoryConnectorSpecResponse,
            Map<String, dynamic>
          >(spec, (value) => value.toMap()),
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            ActiveDirectoryConnectorStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainServiceAccountLoginInformation: pulumi.decodeOptionalObjectInput(
        map['domainServiceAccountLoginInformation'],
        BasicLoginInformationResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      spec: pulumi.decodeObjectInput(
        map['spec'],
        ActiveDirectoryConnectorSpecResponse.fromMap,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        ActiveDirectoryConnectorStatusResponse.fromMap,
      ),
    );
  }
}
