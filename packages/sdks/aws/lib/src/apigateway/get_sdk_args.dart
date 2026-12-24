// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigateway_get_sdk_get_sdk_args_doc}
/// Arguments for getSdk.
/// {@endtemplate}
/// {@macro pulumi_apigateway_get_sdk_get_sdk_args_doc}
class const GetSdkArgs({
  /// Key-value map of query string parameters `sdkType` properties of the SDK. For SDK Type of `objectivec` or `swift`, a parameter named `classPrefix` is required. For SDK Type of `android`, parameters named `groupId`, `artifactId`, `artifactVersion`, and `invokerPackage` are required. For SDK Type of `java`, parameters named `serviceName` and `javaPackageName` are required.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier of the associated REST API.
  required final pulumi.Input<String> restApiId,

  /// Language for the generated SDK. Currently `java`, `javascript`, `android`, `objectivec` (for iOS), `swift` (for iOS), and `ruby` are supported.
  required final pulumi.Input<String> sdkType,

  /// Name of the Stage that will be exported.
  required final pulumi.Input<String> stageName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters': ?parameters,
      'region': ?region,
      'restApiId': restApiId,
      'sdkType': sdkType,
      'stageName': stageName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      restApiId: pulumi.decodeInput(map['restApiId'], pulumi.decodeString),
      sdkType: pulumi.decodeInput(map['sdkType'], pulumi.decodeString),
      stageName: pulumi.decodeInput(map['stageName'], pulumi.decodeString),
    );
  }
}
