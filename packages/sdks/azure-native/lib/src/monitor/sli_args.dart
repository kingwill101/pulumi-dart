// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity.dart';
import 'sli_resource.dart';

/// {@template pulumi_monitor_sli_args_doc}
/// The set of arguments for Sli.
/// {@endtemplate}
/// {@macro pulumi_monitor_sli_args_doc}
class const SliArgs({
  /// The managed service identities assigned to this resource.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The resource-specific properties for this resource.
  final pulumi.Input<SliResource?>? properties,

  /// The name of the service group.
  required final pulumi.Input<String> serviceGroupName,

  /// Name of the SLI that is given by the user.
  final pulumi.Input<String?>? sliName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            SliResource,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'serviceGroupName': serviceGroupName,
      'sliName': ?sliName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        SliResource.fromMap,
      ),
      serviceGroupName: pulumi.decodeInput(
        map['serviceGroupName'],
        pulumi.decodeString,
      ),
      sliName: pulumi.decodeOptionalInput(map['sliName'], pulumi.decodeString),
    );
  }
}
