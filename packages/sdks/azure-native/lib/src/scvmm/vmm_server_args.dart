// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'vmmserver_properties_credentials.dart';

/// {@template pulumi_scvmm_vmm_server_args_doc}
/// The set of arguments for VmmServer.
/// {@endtemplate}
/// {@macro pulumi_scvmm_vmm_server_args_doc}
class const VmmServerArgs({
  /// Credentials to connect to VMMServer.
  final pulumi.Input<VMMServerPropertiesCredentials?>? credentials,

  /// The extended location.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// Fqdn is the hostname/ip of the vmmServer.
  required final pulumi.Input<String> fqdn,

  /// Gets or sets the location.
  final pulumi.Input<String?>? location,

  /// Port is the port on which the vmmServer is listening.
  final pulumi.Input<int?>? port,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags
  final pulumi.Input<Map<String, String>?>? tags,

  /// Name of the VMMServer.
  final pulumi.Input<String?>? vmmServerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            VMMServerPropertiesCredentials,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'fqdn': fqdn,
      'location': ?location,
      'port': ?port,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'vmmServerName': ?vmmServerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentials: pulumi.decodeOptionalObjectInput(
        map['credentials'],
        VMMServerPropertiesCredentials.fromMap,
      ),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      fqdn: pulumi.decodeInput(map['fqdn'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vmmServerName: pulumi.decodeOptionalInput(
        map['vmmServerName'],
        pulumi.decodeString,
      ),
    );
  }
}
