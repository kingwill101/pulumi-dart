// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the properties of a gallery inVMAccessControlProfile.
class const GalleryInVMAccessControlProfilePropertiesResponse({
  /// This property allows you to specify the Endpoint type for which this profile is defining the access control for. Possible values are: 'WireServer' or 'IMDS'
  required final pulumi.Input<String> applicableHostEndpoint,

  /// The description of this gallery inVMAccessControlProfile resources. This property is updatable.
  final pulumi.Input<String?>? description,

  /// This property allows you to specify the OS type of the VMs/VMSS for which this profile can be used against. Possible values are: 'Windows' or 'Linux'
  required final pulumi.Input<String> osType,

  /// The provisioning state, which only appears in the response.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicableHostEndpoint': applicableHostEndpoint,
      'description': ?description,
      'osType': osType,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicableHostEndpoint: pulumi.decodeInput(
        map['applicableHostEndpoint'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      osType: pulumi.decodeInput(map['osType'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
