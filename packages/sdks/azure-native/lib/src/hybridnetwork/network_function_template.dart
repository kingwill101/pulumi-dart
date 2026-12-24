// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_function_role_configuration.dart';

/// The network function template.
class const NetworkFunctionTemplate({
  /// An array of network function role definitions.
  final pulumi.Input<List<NetworkFunctionRoleConfiguration>?>?
  networkFunctionRoleConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkFunctionRoleConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkFunctionRoleConfiguration>,
            List<Map<String, dynamic>>
          >(
            networkFunctionRoleConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkFunctionRoleConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkFunctionRoleConfigurations: pulumi.decodeOptionalInput(
        map['networkFunctionRoleConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkFunctionRoleConfiguration.fromMap,
        ),
      ),
    );
  }
}
