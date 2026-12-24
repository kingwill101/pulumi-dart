// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'runtime_response_dotnet.dart';
import 'runtime_response_java.dart';

/// Container App Runtime configuration.
class const RuntimeResponse({
  /// .NET app configuration
  final pulumi.Input<RuntimeResponseDotnet?>? dotnet,

  /// Java app configuration
  final pulumi.Input<RuntimeResponseJava?>? java,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dotnet':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeResponseDotnet,
            Map<String, dynamic>
          >(dotnet, (value) => value.toMap()),
      'java':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeResponseJava,
            Map<String, dynamic>
          >(java, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dotnet: pulumi.decodeOptionalObjectInput(
        map['dotnet'],
        RuntimeResponseDotnet.fromMap,
      ),
      java: pulumi.decodeOptionalObjectInput(
        map['java'],
        RuntimeResponseJava.fromMap,
      ),
    );
  }
}
