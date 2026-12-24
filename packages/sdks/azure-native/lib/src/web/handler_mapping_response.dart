// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The IIS handler mappings used to define which handler processes HTTP requests with certain extension.
/// For example, it is used to configure php-cgi.exe process to handle all HTTP requests with *.php extension.
class const HandlerMappingResponse({
  /// Command-line arguments to be passed to the script processor.
  final pulumi.Input<String?>? arguments,

  /// Requests with this extension will be handled using the specified FastCGI application.
  final pulumi.Input<String?>? extension,

  /// The absolute path to the FastCGI application.
  final pulumi.Input<String?>? scriptProcessor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arguments': ?arguments,
      'extension': ?extension,
      'scriptProcessor': ?scriptProcessor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arguments: pulumi.decodeOptionalInput(
        map['arguments'],
        pulumi.decodeString,
      ),
      extension: pulumi.decodeOptionalInput(
        map['extension'],
        pulumi.decodeString,
      ),
      scriptProcessor: pulumi.decodeOptionalInput(
        map['scriptProcessor'],
        pulumi.decodeString,
      ),
    );
  }
}
