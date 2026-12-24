// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ModelPrimaryContainerAdditionalModelDataSourceS3DataSourceHubAccessConfig({
  /// Versioned ARN of the private hub content to deploy, such as the `versionedHubContentArn` of an `aws.sagemaker.HubContentReference`. `s3Uri` must match the hub content's hosting artifact URI.
  required final pulumi.Input<String> hubContentArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hubContentArn': hubContentArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hubContentArn: pulumi.decodeInput(
        map['hubContentArn'],
        pulumi.decodeString,
      ),
    );
  }
}
