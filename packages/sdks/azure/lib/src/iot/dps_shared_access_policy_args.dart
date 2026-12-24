// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iot_dps_shared_access_policy_dps_shared_access_policy_args_doc}
/// The set of arguments for DpsSharedAccessPolicy.
/// {@endtemplate}
/// {@macro pulumi_iot_dps_shared_access_policy_dps_shared_access_policy_args_doc}
class const DpsSharedAccessPolicyArgs({
  /// Adds `EnrollmentRead` permission to this Shared Access Account. It allows read access to enrollment data.
  ///
  /// &gt; **Note:** When `enrollmentRead` is set to `true`, `registrationRead` must also be set to true. This is a limitation of the Azure REST API
  final pulumi.Input<bool?>? enrollmentRead,

  /// Adds `EnrollmentWrite` permission to this Shared Access Account. It allows write access to enrollment data.
  ///
  /// &gt; **Note:** When `registrationWrite` is set to `true`, `enrollmentRead`, `registrationRead`, and `registrationWrite` must also be set to true. This is a requirement of the Azure API.
  final pulumi.Input<bool?>? enrollmentWrite,

  /// The name of the IoT Hub Device Provisioning service to which this Shared Access Policy belongs. Changing this forces a new resource to be created.
  required final pulumi.Input<String> iothubDpsName,

  /// Specifies the name of the IotHub Shared Access Policy resource. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Adds `RegistrationStatusRead` permission to this Shared Access Account. It allows read access to device registrations.
  final pulumi.Input<bool?>? registrationRead,

  /// Adds `RegistrationStatusWrite` permission to this Shared Access Account. It allows write access to device registrations.
  ///
  /// &gt; **Note:** When `registrationWrite` is set to `true`, `registrationRead` must also be set to true. This is a requirement of the Azure API.
  final pulumi.Input<bool?>? registrationWrite,

  /// The name of the resource group under which the IotHub Shared Access Policy resource has to be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Adds `ServiceConfig` permission to this Shared Access Account. It allows configuration of the Device Provisioning Service.
  ///
  /// &gt; **Note:** At least one of `registrationRead`, `registrationWrite`, `serviceConfig`, `enrollmentRead`, `enrollmentWrite` permissions must be set to `true`.
  final pulumi.Input<bool?>? serviceConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enrollmentRead': ?enrollmentRead,
      'enrollmentWrite': ?enrollmentWrite,
      'iothubDpsName': iothubDpsName,
      'name': ?name,
      'registrationRead': ?registrationRead,
      'registrationWrite': ?registrationWrite,
      'resourceGroupName': resourceGroupName,
      'serviceConfig': ?serviceConfig,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enrollmentRead: pulumi.decodeOptionalInput(
        map['enrollmentRead'],
        pulumi.decodeBool,
      ),
      enrollmentWrite: pulumi.decodeOptionalInput(
        map['enrollmentWrite'],
        pulumi.decodeBool,
      ),
      iothubDpsName: pulumi.decodeInput(
        map['iothubDpsName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      registrationRead: pulumi.decodeOptionalInput(
        map['registrationRead'],
        pulumi.decodeBool,
      ),
      registrationWrite: pulumi.decodeOptionalInput(
        map['registrationWrite'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceConfig: pulumi.decodeOptionalInput(
        map['serviceConfig'],
        pulumi.decodeBool,
      ),
    );
  }
}
