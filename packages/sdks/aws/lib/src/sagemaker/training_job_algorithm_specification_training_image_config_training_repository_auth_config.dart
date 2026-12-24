// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrainingJobAlgorithmSpecificationTrainingImageConfigTrainingRepositoryAuthConfig({
  /// ARN of the Lambda function that provides credentials to authenticate to the private Docker registry.
  final pulumi.Input<String?>? trainingRepositoryCredentialsProviderArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'trainingRepositoryCredentialsProviderArn':
          ?trainingRepositoryCredentialsProviderArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      trainingRepositoryCredentialsProviderArn: pulumi.decodeOptionalInput(
        map['trainingRepositoryCredentialsProviderArn'],
        pulumi.decodeString,
      ),
    );
  }
}
