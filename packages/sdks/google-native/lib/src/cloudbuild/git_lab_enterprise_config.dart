// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_directory_config.dart';

/// GitLabEnterpriseConfig represents the configuration for a GitLabEnterprise integration.
class const GitLabEnterpriseConfig({
  /// Immutable. The URI of the GitlabEnterprise host.
  final pulumi.Input<String?>? hostUri,

  /// The Service Directory configuration to be used when reaching out to the GitLab Enterprise instance.
  final pulumi.Input<ServiceDirectoryConfig?>? serviceDirectoryConfig,

  /// The SSL certificate to use in requests to GitLab Enterprise instances.
  final pulumi.Input<String?>? sslCa,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostUri': ?hostUri,
      'serviceDirectoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceDirectoryConfig,
            Map<String, dynamic>
          >(serviceDirectoryConfig, (value) => value.toMap()),
      'sslCa': ?sslCa,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostUri: pulumi.decodeOptionalInput(map['hostUri'], pulumi.decodeString),
      serviceDirectoryConfig: pulumi.decodeOptionalObjectInput(
        map['serviceDirectoryConfig'],
        ServiceDirectoryConfig.fromMap,
      ),
      sslCa: pulumi.decodeOptionalInput(map['sslCa'], pulumi.decodeString),
    );
  }
}
