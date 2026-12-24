// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extension_instance_view_response_status.dart';

/// Describes the Extension Instance View.
class const ExtensionInstanceViewResponse({
  /// The extension name.
  final pulumi.Input<String?>? name,

  /// Instance view status.
  final pulumi.Input<ExtensionInstanceViewResponseStatus?>? status,

  /// Specifies the type of the extension; an example is "MicrosoftMonitoringAgent".
  final pulumi.Input<String?>? type,

  /// Specifies the version of the script handler.
  final pulumi.Input<String?>? typeHandlerVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'status':
          ?pulumi.Input.mapOptionalInputValue<
            ExtensionInstanceViewResponseStatus,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'type': ?type,
      'typeHandlerVersion': ?typeHandlerVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptionalObjectInput(
        map['status'],
        ExtensionInstanceViewResponseStatus.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      typeHandlerVersion: pulumi.decodeOptionalInput(
        map['typeHandlerVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
