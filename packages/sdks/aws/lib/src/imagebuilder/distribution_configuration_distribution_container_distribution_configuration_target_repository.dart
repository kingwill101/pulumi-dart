// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionConfigurationDistributionContainerDistributionConfigurationTargetRepository({
  /// The name of the container repository where the output container image is stored. This name is prefixed by the repository location.
  required final pulumi.Input<String> repositoryName,

  /// The service in which this image is registered. Valid values: `ECR`.
  required final pulumi.Input<String> service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'repositoryName': repositoryName,
      'service': service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      repositoryName: pulumi.decodeInput(
        map['repositoryName'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
    );
  }
}
