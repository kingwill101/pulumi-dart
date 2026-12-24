// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_container_response.dart';

/// Custom container user source info
class const CustomContainerUserSourceInfoResponse({
  /// Custom container payload
  final pulumi.Input<CustomContainerResponse?>? customContainer,

  /// Type of the source uploaded
  /// Expected value is 'Container'.
  required final pulumi.Input<String> type,

  /// Version of the source
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customContainer':
          ?pulumi.Input.mapOptionalInputValue<
            CustomContainerResponse,
            Map<String, dynamic>
          >(customContainer, (value) => value.toMap()),
      'type': type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customContainer: pulumi.decodeOptionalObjectInput(
        map['customContainer'],
        CustomContainerResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
