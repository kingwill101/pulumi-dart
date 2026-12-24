// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location.dart';
import 'vicredential.dart';

/// {@template pulumi_connectedvmwarevsphere_vcenter_args_doc}
/// The set of arguments for VCenter.
/// {@endtemplate}
/// {@macro pulumi_connectedvmwarevsphere_vcenter_args_doc}
class const VCenterArgs({
  /// Username / Password Credentials to connect to vcenter.
  final pulumi.Input<VICredential?>? credentials,

  /// Gets or sets the extended location.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// Gets or sets the FQDN/IPAddress of the vCenter.
  required final pulumi.Input<String> fqdn,

  /// Metadata used by portal/tooling/etc to render different UX experiences for resources of the same type; e.g. ApiApps are a kind of Microsoft.Web/sites type.  If supported, the resource provider must validate and persist this value.
  final pulumi.Input<String?>? kind,

  /// Gets or sets the location.
  final pulumi.Input<String?>? location,

  /// Gets or sets the port of the vCenter.
  final pulumi.Input<int?>? port,

  /// The Resource Group Name.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets the Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Name of the vCenter.
  final pulumi.Input<String?>? vcenterName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentials':
          ?pulumi.Input.mapOptionalInputValue<
            VICredential,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'fqdn': fqdn,
      'kind': ?kind,
      'location': ?location,
      'port': ?port,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'vcenterName': ?vcenterName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentials: pulumi.decodeOptionalObjectInput(
        map['credentials'],
        VICredential.fromMap,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      fqdn: pulumi.decodeInput(map['fqdn'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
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
      vcenterName: pulumi.decodeOptionalInput(
        map['vcenterName'],
        pulumi.decodeString,
      ),
    );
  }
}
