// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_traffic_manager_get_traffic_manager_args_doc}
/// Arguments for getTrafficManager.
/// {@endtemplate}
/// {@macro pulumi_network_get_traffic_manager_get_traffic_manager_args_doc}
class const GetTrafficManagerArgs({
  /// Specifies the name of the Location, for example `World`, `Europe` or `Germany`.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(name: pulumi.decodeInput(map['name'], pulumi.decodeString));
  }
}
