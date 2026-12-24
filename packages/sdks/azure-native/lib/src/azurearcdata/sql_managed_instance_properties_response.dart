// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_login_information_response.dart';
import 'sql_managed_instance_k8s_raw_response.dart';

/// Properties of sqlManagedInstance.
class SqlManagedInstancePropertiesResponse {
  /// The instance admin user
  final pulumi.Input<String?>? admin;

  /// Username and password for basic authentication.
  final pulumi.Input<BasicLoginInformationResponse?>? basicLoginInformation;

  /// If a CustomLocation is provided, this contains the ARM id of the connected cluster the custom location belongs to.
  final pulumi.Input<String?>? clusterId;

  /// null
  final pulumi.Input<String?>? dataControllerId;

  /// The instance end time
  final pulumi.Input<String?>? endTime;

  /// If a CustomLocation is provided, this contains the ARM id of the extension the custom location belongs to.
  final pulumi.Input<String?>? extensionId;

  /// The raw kubernetes information
  final pulumi.Input<SqlManagedInstanceK8sRawResponse?>? k8sRaw;

  /// Last uploaded date from Kubernetes cluster. Defaults to current date time
  final pulumi.Input<String?>? lastUploadedDate;

  /// The license type to apply for this managed instance.
  final pulumi.Input<String?>? licenseType;

  /// The provisioning state of the Arc-enabled SQL Managed Instance resource.
  final pulumi.Input<String> provisioningState;

  /// The instance start time
  final pulumi.Input<String?>? startTime;

  /// Creates a new [SqlManagedInstancePropertiesResponse].
  /// [admin] The instance admin user
  /// [basicLoginInformation] Username and password for basic authentication.
  /// [clusterId] If a CustomLocation is provided, this contains the ARM id of the connected cluster the custom location belongs to.
  /// [dataControllerId] null
  /// [endTime] The instance end time
  /// [extensionId] If a CustomLocation is provided, this contains the ARM id of the extension the custom location belongs to.
  /// [k8sRaw] The raw kubernetes information
  /// [lastUploadedDate] Last uploaded date from Kubernetes cluster. Defaults to current date time
  /// [licenseType] The license type to apply for this managed instance.
  /// [provisioningState] The provisioning state of the Arc-enabled SQL Managed Instance resource.
  /// [startTime] The instance start time
  new({
    this.admin,
    this.basicLoginInformation,
    this.clusterId,
    this.dataControllerId,
    this.endTime,
    this.extensionId,
    this.k8sRaw,
    this.lastUploadedDate,
    pulumi.Input<String?>? licenseType,
    required this.provisioningState,
    this.startTime,
  }) : licenseType = licenseType ?? pulumi.Input.fromValue('BasePrice');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'admin': ?admin,
      'basicLoginInformation':
          ?pulumi.Input.mapOptionalInputValue<
            BasicLoginInformationResponse,
            Map<String, dynamic>
          >(basicLoginInformation, (value) => value.toMap()),
      'clusterId': ?clusterId,
      'dataControllerId': ?dataControllerId,
      'endTime': ?endTime,
      'extensionId': ?extensionId,
      'k8sRaw':
          ?pulumi.Input.mapOptionalInputValue<
            SqlManagedInstanceK8sRawResponse,
            Map<String, dynamic>
          >(k8sRaw, (value) => value.toMap()),
      'lastUploadedDate': ?lastUploadedDate,
      'licenseType': ?licenseType,
      'provisioningState': provisioningState,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      admin: pulumi.decodeOptionalInput(map['admin'], pulumi.decodeString),
      basicLoginInformation: pulumi.decodeOptionalObjectInput(
        map['basicLoginInformation'],
        BasicLoginInformationResponse.fromMap,
      ),
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      dataControllerId: pulumi.decodeOptionalInput(
        map['dataControllerId'],
        pulumi.decodeString,
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      extensionId: pulumi.decodeOptionalInput(
        map['extensionId'],
        pulumi.decodeString,
      ),
      k8sRaw: pulumi.decodeOptionalObjectInput(
        map['k8sRaw'],
        SqlManagedInstanceK8sRawResponse.fromMap,
      ),
      lastUploadedDate: pulumi.decodeOptionalInput(
        map['lastUploadedDate'],
        pulumi.decodeString,
      ),
      licenseType: pulumi.decodeOptionalInput(
        map['licenseType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
