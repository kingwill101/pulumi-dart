// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ec2_instance_properties.dart';

/// {@template pulumi_awsconnector_ec2_instance_args_doc}
/// The set of arguments for Ec2Instance.
/// {@endtemplate}
/// {@macro pulumi_awsconnector_ec2_instance_args_doc}
class const Ec2InstanceArgs({
  /// The resource-specific properties for this resource.
  final pulumi.Input<Ec2InstanceProperties?>? properties,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            Ec2InstanceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        Ec2InstanceProperties.fromMap,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
