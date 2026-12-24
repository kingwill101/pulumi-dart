// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_ccfproperties.dart';

/// {@template pulumi_confidentialledger_managed_ccfargs_doc}
/// The set of arguments for ManagedCCF.
/// {@endtemplate}
/// {@macro pulumi_confidentialledger_managed_ccfargs_doc}
class const ManagedCCFArgs({
  /// Name of the Managed CCF
  final pulumi.Input<String?>? appName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Properties of Managed CCF Resource.
  final pulumi.Input<ManagedCCFProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appName': ?appName,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedCCFProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appName: pulumi.decodeOptionalInput(map['appName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ManagedCCFProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
