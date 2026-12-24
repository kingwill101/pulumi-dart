// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connections_get_managed_api_get_managed_api_args_doc}
/// Arguments for getManagedApi.
/// {@endtemplate}
/// {@macro pulumi_connections_get_managed_api_get_managed_api_args_doc}
class const GetManagedApiArgs({
  /// The Azure location for this Managed API.
  required final pulumi.Input<String> location,

  /// Specifies the name of the Managed API.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'location': location, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
