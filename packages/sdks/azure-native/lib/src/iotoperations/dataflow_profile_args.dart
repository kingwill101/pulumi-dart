// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_profile_properties.dart';
import 'extended_location.dart';

/// {@template pulumi_iotoperations_dataflow_profile_args_doc}
/// The set of arguments for DataflowProfile.
/// {@endtemplate}
/// {@macro pulumi_iotoperations_dataflow_profile_args_doc}
class const DataflowProfileArgs({
  /// Name of Instance dataflowProfile resource
  final pulumi.Input<String?>? dataflowProfileName,

  /// Edge location of the resource.
  required final pulumi.Input<ExtendedLocation> extendedLocation,

  /// Name of instance.
  required final pulumi.Input<String> instanceName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<DataflowProfileProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataflowProfileName': ?dataflowProfileName,
      'extendedLocation':
          pulumi.Input.mapInputValue<ExtendedLocation, Map<String, dynamic>>(
            extendedLocation,
            (value) => value.toMap(),
          ),
      'instanceName': instanceName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowProfileProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataflowProfileName: pulumi.decodeOptionalInput(
        map['dataflowProfileName'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      instanceName: pulumi.decodeInput(
        map['instanceName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        DataflowProfileProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
