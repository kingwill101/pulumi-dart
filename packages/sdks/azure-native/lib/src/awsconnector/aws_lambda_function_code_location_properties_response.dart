// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of awsLambdaFunctionCodeLocation
class const AwsLambdaFunctionCodeLocationPropertiesResponse({
  /// &lt;p&gt;URI of a container image in the Amazon ECR registry.&lt;/p&gt;
  final pulumi.Input<String?>? imageUri,

  /// &lt;p&gt;A presigned URL that you can use to download the deployment package.&lt;/p&gt;
  final pulumi.Input<String?>? location,

  /// &lt;p&gt;The service that's hosting the file.&lt;/p&gt;
  final pulumi.Input<String?>? repositoryType,

  /// &lt;p&gt;The resolved URI for the image.&lt;/p&gt;
  final pulumi.Input<String?>? resolvedImageUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageUri': ?imageUri,
      'location': ?location,
      'repositoryType': ?repositoryType,
      'resolvedImageUri': ?resolvedImageUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      imageUri: pulumi.decodeOptionalInput(
        map['imageUri'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      repositoryType: pulumi.decodeOptionalInput(
        map['repositoryType'],
        pulumi.decodeString,
      ),
      resolvedImageUri: pulumi.decodeOptionalInput(
        map['resolvedImageUri'],
        pulumi.decodeString,
      ),
    );
  }
}
