// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataplex_v1_get_data_attribute_binding_args_doc}
/// Arguments for getDataAttributeBinding.
/// {@endtemplate}
/// {@macro pulumi_dataplex_v1_get_data_attribute_binding_args_doc}
class const GetDataAttributeBindingArgs({
  required final pulumi.Input<String> dataAttributeBindingId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataAttributeBindingId': dataAttributeBindingId,
      'location': location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataAttributeBindingId: pulumi.decodeInput(
        map['dataAttributeBindingId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
