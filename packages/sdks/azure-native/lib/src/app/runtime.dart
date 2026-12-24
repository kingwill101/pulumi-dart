// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'runtime_dotnet.dart';
import 'runtime_java.dart';

/// Container App Runtime configuration.
class const Runtime({
  /// .NET app configuration
  final pulumi.Input<RuntimeDotnet?>? dotnet,

  /// Java app configuration
  final pulumi.Input<RuntimeJava?>? java,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dotnet':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeDotnet,
            Map<String, dynamic>
          >(dotnet, (value) => value.toMap()),
      'java':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeJava,
            Map<String, dynamic>
          >(java, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dotnet: pulumi.decodeOptionalObjectInput(
        map['dotnet'],
        RuntimeDotnet.fromMap,
      ),
      java: pulumi.decodeOptionalObjectInput(map['java'], RuntimeJava.fromMap),
    );
  }
}
