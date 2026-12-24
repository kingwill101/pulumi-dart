// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ModelPrimaryContainerImageConfigRepositoryAuthConfig({
  /// ARN of an AWS Lambda function that provides credentials to authenticate to the private Docker registry where your model image is hosted. For information about how to create an AWS Lambda function, see [Create a Lambda function with the console](https://docs.aws.amazon.com/lambda/latest/dg/getting-started-create-function.html) in the _AWS Lambda Developer Guide_.
  required final pulumi.Input<String> repositoryCredentialsProviderArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'repositoryCredentialsProviderArn': repositoryCredentialsProviderArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      repositoryCredentialsProviderArn: pulumi.decodeInput(
        map['repositoryCredentialsProviderArn'],
        pulumi.decodeString,
      ),
    );
  }
}
