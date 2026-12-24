// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWindowsWebAppSiteConfigHandlerMapping({
  /// The command-line arguments to be passed to the script processor.
  required final pulumi.Input<String> arguments,

  /// The extension to be handled by the specified FastCGI application.
  required final pulumi.Input<String> extension,

  /// The absolute path to the FastCGI application.
  required final pulumi.Input<String> scriptProcessorPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arguments': arguments,
      'extension': extension,
      'scriptProcessorPath': scriptProcessorPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arguments: pulumi.decodeInput(map['arguments'], pulumi.decodeString),
      extension: pulumi.decodeInput(map['extension'], pulumi.decodeString),
      scriptProcessorPath: pulumi.decodeInput(
        map['scriptProcessorPath'],
        pulumi.decodeString,
      ),
    );
  }
}
