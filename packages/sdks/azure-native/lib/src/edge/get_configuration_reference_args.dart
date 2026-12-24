// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_edge_get_configuration_reference_args_doc}
/// Arguments for getConfigurationReference.
/// {@endtemplate}
/// {@macro pulumi_edge_get_configuration_reference_args_doc}
class const GetConfigurationReferenceArgs({
  /// The name of the ConfigurationReference
  required final pulumi.Input<String> configurationReferenceName,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationReferenceName': configurationReferenceName,
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationReferenceName: pulumi.decodeInput(
        map['configurationReferenceName'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
