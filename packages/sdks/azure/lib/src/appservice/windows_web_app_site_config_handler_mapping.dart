// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsWebAppSiteConfigHandlerMapping({
  /// Specifies the command-line arguments to be passed to the script processor.
  final pulumi.Input<String?>? arguments,

  /// Specifies which extension to be handled by the specified FastCGI application.
  required final pulumi.Input<String> extension,

  /// Specifies the absolute path to the FastCGI application.
  required final pulumi.Input<String> scriptProcessorPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arguments': ?arguments,
      'extension': extension,
      'scriptProcessorPath': scriptProcessorPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arguments: pulumi.decodeOptionalInput(
        map['arguments'],
        pulumi.decodeString,
      ),
      extension: pulumi.decodeInput(map['extension'], pulumi.decodeString),
      scriptProcessorPath: pulumi.decodeInput(
        map['scriptProcessorPath'],
        pulumi.decodeString,
      ),
    );
  }
}
