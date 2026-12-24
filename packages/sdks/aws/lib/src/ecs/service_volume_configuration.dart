// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_volume_configuration_managed_ebs_volume.dart';

class const ServiceVolumeConfiguration({
  /// Configuration for the Amazon EBS volume that Amazon ECS creates and manages on your behalf. See below.
  required final pulumi.Input<ServiceVolumeConfigurationManagedEbsVolume>
  managedEbsVolume,

  /// Name of the volume.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedEbsVolume':
          pulumi.Input.mapInputValue<
            ServiceVolumeConfigurationManagedEbsVolume,
            Map<String, dynamic>
          >(managedEbsVolume, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedEbsVolume: pulumi.decodeObjectInput(
        map['managedEbsVolume'],
        ServiceVolumeConfigurationManagedEbsVolume.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
