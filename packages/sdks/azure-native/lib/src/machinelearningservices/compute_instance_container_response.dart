// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_instance_environment_info_response.dart';

/// Defines an Aml Instance container.
class const ComputeInstanceContainerResponse({
  /// Auto save settings.
  final pulumi.Input<String?>? autosave,

  /// Environment information of this container.
  final pulumi.Input<ComputeInstanceEnvironmentInfoResponse?>? environment,

  /// Information of GPU.
  final pulumi.Input<String?>? gpu,

  /// Name of the ComputeInstance container.
  final pulumi.Input<String?>? name,

  /// network of this container.
  final pulumi.Input<String?>? network,

  /// services of this containers.
  required final pulumi.Input<List<dynamic>> services,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autosave': ?autosave,
      'environment':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeInstanceEnvironmentInfoResponse,
            Map<String, dynamic>
          >(environment, (value) => value.toMap()),
      'gpu': ?gpu,
      'name': ?name,
      'network': ?network,
      'services': services,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autosave: pulumi.decodeOptionalInput(
        map['autosave'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeOptionalObjectInput(
        map['environment'],
        ComputeInstanceEnvironmentInfoResponse.fromMap,
      ),
      gpu: pulumi.decodeOptionalInput(map['gpu'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      services: pulumi.decodeInput(
        map['services'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
