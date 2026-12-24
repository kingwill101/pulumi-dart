// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gce_setup.dart';

/// {@template pulumi_notebooks_v2_instance_notebooks_v2_args_doc}
/// The set of arguments for Instance.
/// {@endtemplate}
/// {@macro pulumi_notebooks_v2_instance_notebooks_v2_args_doc}
class const InstanceNotebooksV2Args({
  /// Optional. If true, the notebook instance will not register with the proxy.
  final pulumi.Input<bool?>? disableProxyAccess,

  /// Optional. Compute Engine setup for the notebook. Uses notebook-defined fields.
  final pulumi.Input<GceSetup?>? gceSetup,

  /// Required. User-defined unique ID of this instance.
  required final pulumi.Input<String> instanceId,

  /// Optional. Input only. The owner of this instance after creation. Format: `alias@example.com` Currently supports one owner only. If not specified, all of the service account users of your VM instance's service account can use the instance.
  final pulumi.Input<List<String>?>? instanceOwners,

  /// Optional. Labels to apply to this instance. These can be later modified by the UpdateInstance method.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Optional. Idempotent request UUID.
  final pulumi.Input<String?>? requestId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableProxyAccess': ?disableProxyAccess,
      'gceSetup':
          ?pulumi.Input.mapOptionalInputValue<GceSetup, Map<String, dynamic>>(
            gceSetup,
            (value) => value.toMap(),
          ),
      'instanceId': instanceId,
      'instanceOwners': ?instanceOwners,
      'labels': ?labels,
      'location': ?location,
      'project': ?project,
      'requestId': ?requestId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableProxyAccess: pulumi.decodeOptionalInput(
        map['disableProxyAccess'],
        pulumi.decodeBool,
      ),
      gceSetup: pulumi.decodeOptionalObjectInput(
        map['gceSetup'],
        GceSetup.fromMap,
      ),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      instanceOwners: pulumi.decodeOptionalInput(
        map['instanceOwners'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
    );
  }
}
