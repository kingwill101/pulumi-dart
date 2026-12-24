// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_login_information_response.dart';

/// Postgres Instance properties.
class const PostgresInstancePropertiesResponse({
  /// The instance admin
  final pulumi.Input<String?>? admin,

  /// Username and password for basic authentication.
  final pulumi.Input<BasicLoginInformationResponse?>? basicLoginInformation,

  /// The data controller id
  final pulumi.Input<String?>? dataControllerId,

  /// The raw kubernetes information
  final pulumi.Input<dynamic>? k8sRaw,

  /// Last uploaded date from Kubernetes cluster. Defaults to current date time
  final pulumi.Input<String?>? lastUploadedDate,

  /// The provisioning state of the Azure Arc-enabled PostgreSQL instance.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'admin': ?admin,
      'basicLoginInformation':
          ?pulumi.Input.mapOptionalInputValue<
            BasicLoginInformationResponse,
            Map<String, dynamic>
          >(basicLoginInformation, (value) => value.toMap()),
      'dataControllerId': ?dataControllerId,
      'k8sRaw': ?k8sRaw,
      'lastUploadedDate': ?lastUploadedDate,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      admin: pulumi.decodeOptionalInput(map['admin'], pulumi.decodeString),
      basicLoginInformation: pulumi.decodeOptionalObjectInput(
        map['basicLoginInformation'],
        BasicLoginInformationResponse.fromMap,
      ),
      dataControllerId: pulumi.decodeOptionalInput(
        map['dataControllerId'],
        pulumi.decodeString,
      ),
      k8sRaw: pulumi.decodeOptionalInput(map['k8sRaw'], (value) => value),
      lastUploadedDate: pulumi.decodeOptionalInput(
        map['lastUploadedDate'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
