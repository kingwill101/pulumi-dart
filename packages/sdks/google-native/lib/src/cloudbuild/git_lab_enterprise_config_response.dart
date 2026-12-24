// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_directory_config_response.dart';

/// GitLabEnterpriseConfig represents the configuration for a GitLabEnterprise integration.
class const GitLabEnterpriseConfigResponse({
  /// Immutable. The URI of the GitlabEnterprise host.
  required final pulumi.Input<String> hostUri,

  /// The Service Directory configuration to be used when reaching out to the GitLab Enterprise instance.
  required final pulumi.Input<ServiceDirectoryConfigResponse>
  serviceDirectoryConfig,

  /// The SSL certificate to use in requests to GitLab Enterprise instances.
  required final pulumi.Input<String> sslCa,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostUri': hostUri,
      'serviceDirectoryConfig':
          pulumi.Input.mapInputValue<
            ServiceDirectoryConfigResponse,
            Map<String, dynamic>
          >(serviceDirectoryConfig, (value) => value.toMap()),
      'sslCa': sslCa,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostUri: pulumi.decodeInput(map['hostUri'], pulumi.decodeString),
      serviceDirectoryConfig: pulumi.decodeObjectInput(
        map['serviceDirectoryConfig'],
        ServiceDirectoryConfigResponse.fromMap,
      ),
      sslCa: pulumi.decodeInput(map['sslCa'], pulumi.decodeString),
    );
  }
}
