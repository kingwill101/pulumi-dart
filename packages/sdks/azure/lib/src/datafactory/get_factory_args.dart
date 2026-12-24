// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datafactory_get_factory_get_factory_args_doc}
/// Arguments for getFactory.
/// {@endtemplate}
/// {@macro pulumi_datafactory_get_factory_get_factory_args_doc}
class const GetFactoryArgs({
  /// The name of this Azure Data Factory.
  required final pulumi.Input<String> name,

  /// The name of the Resource Group where the Azure Data Factory exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
