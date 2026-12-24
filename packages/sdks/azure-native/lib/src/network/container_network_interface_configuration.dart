// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipconfiguration_profile.dart';
import 'sub_resource.dart';

/// Container network interface configuration child resource.
class const ContainerNetworkInterfaceConfiguration({
  /// A list of container network interfaces created from this container network interface configuration.
  final pulumi.Input<List<SubResource>?>? containerNetworkInterfaces,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// A list of ip configurations of the container network interface configuration.
  final pulumi.Input<List<IPConfigurationProfile>?>? ipConfigurations,

  /// The name of the resource. This name can be used to access the resource.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerNetworkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            containerNetworkInterfaces,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'id': ?id,
      'ipConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<IPConfigurationProfile>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  IPConfigurationProfile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerNetworkInterfaces: pulumi.decodeOptionalInput(
        map['containerNetworkInterfaces'],
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptionalInput(
        map['ipConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, IPConfigurationProfile.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
