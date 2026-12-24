// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'active_directory_connector_spec.dart';
import 'active_directory_connector_status.dart';
import 'basic_login_information.dart';

/// The properties of an Active Directory connector resource
class const ActiveDirectoryConnectorProperties({
  /// Username and password for domain service account authentication.
  final pulumi.Input<BasicLoginInformation?>?
  domainServiceAccountLoginInformation,

  /// null
  required final pulumi.Input<ActiveDirectoryConnectorSpec> spec,

  /// null
  final pulumi.Input<ActiveDirectoryConnectorStatus?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainServiceAccountLoginInformation':
          ?pulumi.Input.mapOptionalInputValue<
            BasicLoginInformation,
            Map<String, dynamic>
          >(domainServiceAccountLoginInformation, (value) => value.toMap()),
      'spec':
          pulumi.Input.mapInputValue<
            ActiveDirectoryConnectorSpec,
            Map<String, dynamic>
          >(spec, (value) => value.toMap()),
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            ActiveDirectoryConnectorStatus,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainServiceAccountLoginInformation: pulumi.decodeOptionalObjectInput(
        map['domainServiceAccountLoginInformation'],
        BasicLoginInformation.fromMap,
      ),
      spec: pulumi.decodeObjectInput(
        map['spec'],
        ActiveDirectoryConnectorSpec.fromMap,
      ),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        ActiveDirectoryConnectorStatus.fromMap,
      ),
    );
  }
}
