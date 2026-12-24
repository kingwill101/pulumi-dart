// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apache_tomcat_web_application_response.dart';

/// ApacheTomcat workload instance model custom properties.
class const ApacheTomcatWorkloadInstanceModelCustomPropertiesResponse({
  /// ApacheTomcat web application.
  final pulumi.Input<ApacheTomcatWebApplicationResponse?>?
  apacheTomcatWebApplication,

  /// Gets or sets the instance type.
  /// Expected value is 'ApacheTomcatWorkloadInstanceModelCustomProperties'.
  required final pulumi.Input<String> instanceType,

  /// Gets or sets the Web application ARM id.
  final pulumi.Input<String?>? webAppArmId,

  /// Gets or sets the Web application site name.
  final pulumi.Input<String?>? webAppSiteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apacheTomcatWebApplication':
          ?pulumi.Input.mapOptionalInputValue<
            ApacheTomcatWebApplicationResponse,
            Map<String, dynamic>
          >(apacheTomcatWebApplication, (value) => value.toMap()),
      'instanceType': instanceType,
      'webAppArmId': ?webAppArmId,
      'webAppSiteName': ?webAppSiteName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apacheTomcatWebApplication: pulumi.decodeOptionalObjectInput(
        map['apacheTomcatWebApplication'],
        ApacheTomcatWebApplicationResponse.fromMap,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      webAppArmId: pulumi.decodeOptionalInput(
        map['webAppArmId'],
        pulumi.decodeString,
      ),
      webAppSiteName: pulumi.decodeOptionalInput(
        map['webAppSiteName'],
        pulumi.decodeString,
      ),
    );
  }
}
