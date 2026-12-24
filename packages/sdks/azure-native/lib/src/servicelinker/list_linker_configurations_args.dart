// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicelinker_list_linker_configurations_args_doc}
/// Arguments for listLinkerConfigurations.
/// {@endtemplate}
/// {@macro pulumi_servicelinker_list_linker_configurations_args_doc}
class const ListLinkerConfigurationsArgs({
  /// The name Linker resource.
  required final pulumi.Input<String> linkerName,

  /// The fully qualified Azure Resource manager identifier of the resource to be connected.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkerName': linkerName,
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkerName: pulumi.decodeInput(map['linkerName'], pulumi.decodeString),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
