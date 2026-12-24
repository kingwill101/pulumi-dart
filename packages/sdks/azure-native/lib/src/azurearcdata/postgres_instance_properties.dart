// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_login_information.dart';

/// Postgres Instance properties.
class const PostgresInstanceProperties({
  /// The instance admin
  final pulumi.Input<String?>? admin,

  /// Username and password for basic authentication.
  final pulumi.Input<BasicLoginInformation?>? basicLoginInformation,

  /// The data controller id
  final pulumi.Input<String?>? dataControllerId,

  /// The raw kubernetes information
  final pulumi.Input<dynamic>? k8sRaw,

  /// Last uploaded date from Kubernetes cluster. Defaults to current date time
  final pulumi.Input<String?>? lastUploadedDate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'admin': ?admin,
      'basicLoginInformation':
          ?pulumi.Input.mapOptionalInputValue<
            BasicLoginInformation,
            Map<String, dynamic>
          >(basicLoginInformation, (value) => value.toMap()),
      'dataControllerId': ?dataControllerId,
      'k8sRaw': ?k8sRaw,
      'lastUploadedDate': ?lastUploadedDate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      admin: pulumi.decodeOptionalInput(map['admin'], pulumi.decodeString),
      basicLoginInformation: pulumi.decodeOptionalObjectInput(
        map['basicLoginInformation'],
        BasicLoginInformation.fromMap,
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
    );
  }
}
