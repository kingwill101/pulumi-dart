// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_function_role_configuration_response.dart';

/// The network function template.
class const NetworkFunctionTemplateResponse({
  /// An array of network function role definitions.
  final pulumi.Input<List<NetworkFunctionRoleConfigurationResponse>?>?
  networkFunctionRoleConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkFunctionRoleConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkFunctionRoleConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            networkFunctionRoleConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkFunctionRoleConfigurationResponse,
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
          NetworkFunctionRoleConfigurationResponse.fromMap,
        ),
      ),
    );
  }
}
