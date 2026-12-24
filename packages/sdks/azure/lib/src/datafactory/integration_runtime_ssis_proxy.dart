// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IntegrationRuntimeSsisProxy({
  /// The path in the data store to be used when moving data between Self-Hosted and Azure-SSIS Integration Runtimes.
  final pulumi.Input<String?>? path,

  /// Name of Self Hosted Integration Runtime as a proxy.
  required final pulumi.Input<String> selfHostedIntegrationRuntimeName,

  /// Name of Azure Blob Storage linked service to reference the staging data store to be used when moving data between self-hosted and Azure-SSIS integration runtimes.
  required final pulumi.Input<String> stagingStorageLinkedServiceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'path': ?path,
      'selfHostedIntegrationRuntimeName': selfHostedIntegrationRuntimeName,
      'stagingStorageLinkedServiceName': stagingStorageLinkedServiceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      selfHostedIntegrationRuntimeName: pulumi.decodeInput(
        map['selfHostedIntegrationRuntimeName'],
        pulumi.decodeString,
      ),
      stagingStorageLinkedServiceName: pulumi.decodeInput(
        map['stagingStorageLinkedServiceName'],
        pulumi.decodeString,
      ),
    );
  }
}
