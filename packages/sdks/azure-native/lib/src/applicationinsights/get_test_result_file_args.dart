// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_applicationinsights_get_test_result_file_args_doc}
/// Arguments for getTestResultFile.
/// {@endtemplate}
/// {@macro pulumi_applicationinsights_get_test_result_file_args_doc}
class const GetTestResultFileArgs({
  /// The continuation token.
  final pulumi.Input<String?>? continuationToken,

  /// The format to use when returning the webtest result.
  required final pulumi.Input<String> downloadAs,

  /// The location ID where the webtest was physically run.
  required final pulumi.Input<String> geoLocationId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The success state criteria for the webtest result.
  final pulumi.Input<bool?>? testSuccessfulCriteria,

  /// The posix (epoch) time stamp for the webtest result.
  required final pulumi.Input<int> timeStamp,

  /// The name of the Application Insights webtest resource.
  required final pulumi.Input<String> webTestName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'continuationToken': ?continuationToken,
      'downloadAs': downloadAs,
      'geoLocationId': geoLocationId,
      'resourceGroupName': resourceGroupName,
      'testSuccessfulCriteria': ?testSuccessfulCriteria,
      'timeStamp': timeStamp,
      'webTestName': webTestName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      continuationToken: pulumi.decodeOptionalInput(
        map['continuationToken'],
        pulumi.decodeString,
      ),
      downloadAs: pulumi.decodeInput(map['downloadAs'], pulumi.decodeString),
      geoLocationId: pulumi.decodeInput(
        map['geoLocationId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      testSuccessfulCriteria: pulumi.decodeOptionalInput(
        map['testSuccessfulCriteria'],
        pulumi.decodeBool,
      ),
      timeStamp: pulumi.decodeInput(map['timeStamp'], pulumi.decodeInt),
      webTestName: pulumi.decodeInput(map['webTestName'], pulumi.decodeString),
    );
  }
}
