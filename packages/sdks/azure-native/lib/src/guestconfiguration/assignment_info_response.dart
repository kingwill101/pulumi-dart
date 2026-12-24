// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_info_response.dart';

/// Information about the guest configuration assignment.
class const AssignmentInfoResponse({
  /// Information about the configuration.
  final pulumi.Input<ConfigurationInfoResponse?>? configuration,

  /// Name of the guest configuration assignment.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationInfoResponse,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        ConfigurationInfoResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
