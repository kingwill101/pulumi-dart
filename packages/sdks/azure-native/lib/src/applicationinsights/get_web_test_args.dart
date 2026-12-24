// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_applicationinsights_get_web_test_args_doc}
/// Arguments for getWebTest.
/// {@endtemplate}
/// {@macro pulumi_applicationinsights_get_web_test_args_doc}
class const GetWebTestArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Application Insights WebTest resource.
  required final pulumi.Input<String> webTestName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'webTestName': webTestName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      webTestName: pulumi.decodeInput(map['webTestName'], pulumi.decodeString),
    );
  }
}
