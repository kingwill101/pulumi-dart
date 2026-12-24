// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iisweb_application_response.dart';

/// IIS workload instance model custom properties.
class const IISWorkloadInstanceModelCustomPropertiesResponse({
  /// Gets or sets the container Id.
  final pulumi.Input<String?>? containerName,

  /// Gets or sets the fileshare name.
  final pulumi.Input<String?>? fileshareName,

  /// IISWeb application.
  final pulumi.Input<IISWebApplicationResponse?>? iisWebApplication,

  /// Gets or sets the instance type.
  /// Expected value is 'IISWorkloadInstanceModelCustomProperties'.
  required final pulumi.Input<String> instanceType,

  /// Gets or sets the Web application ARM id.
  final pulumi.Input<String?>? webAppArmId,

  /// Gets or sets the Web application site name.
  final pulumi.Input<String?>? webAppSiteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': ?containerName,
      'fileshareName': ?fileshareName,
      'iisWebApplication':
          ?pulumi.Input.mapOptionalInputValue<
            IISWebApplicationResponse,
            Map<String, dynamic>
          >(iisWebApplication, (value) => value.toMap()),
      'instanceType': instanceType,
      'webAppArmId': ?webAppArmId,
      'webAppSiteName': ?webAppSiteName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeOptionalInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      fileshareName: pulumi.decodeOptionalInput(
        map['fileshareName'],
        pulumi.decodeString,
      ),
      iisWebApplication: pulumi.decodeOptionalObjectInput(
        map['iisWebApplication'],
        IISWebApplicationResponse.fromMap,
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
