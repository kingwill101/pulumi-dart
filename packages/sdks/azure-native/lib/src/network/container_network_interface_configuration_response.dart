// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipconfiguration_profile_response.dart';
import 'sub_resource_response.dart';

/// Container network interface configuration child resource.
class const ContainerNetworkInterfaceConfigurationResponse({
  /// A list of container network interfaces created from this container network interface configuration.
  final pulumi.Input<List<SubResourceResponse>?>? containerNetworkInterfaces,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// A list of ip configurations of the container network interface configuration.
  final pulumi.Input<List<IPConfigurationProfileResponse>?>? ipConfigurations,

  /// The name of the resource. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The provisioning state of the container network interface configuration resource.
  required final pulumi.Input<String> provisioningState,

  /// Sub Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerNetworkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            containerNetworkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'etag': etag,
      'id': ?id,
      'ipConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<IPConfigurationProfileResponse>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  IPConfigurationProfileResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'provisioningState': provisioningState,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerNetworkInterfaces: pulumi.decodeOptionalInput(
        map['containerNetworkInterfaces'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      ipConfigurations: pulumi.decodeOptionalInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          IPConfigurationProfileResponse.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
