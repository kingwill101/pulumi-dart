// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_types.dart';
import 'operating_system_types.dart';

/// Describes the properties of a gallery inVMAccessControlProfile.
class const GalleryInVMAccessControlProfileProperties({
  /// This property allows you to specify the Endpoint type for which this profile is defining the access control for. Possible values are: 'WireServer' or 'IMDS'
  required final pulumi.Input<EndpointTypes> applicableHostEndpoint,

  /// The description of this gallery inVMAccessControlProfile resources. This property is updatable.
  final pulumi.Input<String?>? description,

  /// This property allows you to specify the OS type of the VMs/VMSS for which this profile can be used against. Possible values are: 'Windows' or 'Linux'
  required final pulumi.Input<OperatingSystemTypes> osType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicableHostEndpoint':
          pulumi.Input.mapInputValue<EndpointTypes, String>(
            applicableHostEndpoint,
            (value) => value.wireValue,
          ),
      'description': ?description,
      'osType': pulumi.Input.mapInputValue<OperatingSystemTypes, String>(
        osType,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicableHostEndpoint: pulumi.decodeEnumInput(
        map['applicableHostEndpoint'],
        EndpointTypes.fromValue,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      osType: pulumi.decodeEnumInput(
        map['osType'],
        OperatingSystemTypes.fromValue,
      ),
    );
  }
}
