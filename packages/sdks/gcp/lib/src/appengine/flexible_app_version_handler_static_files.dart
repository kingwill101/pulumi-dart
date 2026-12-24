// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlexibleAppVersionHandlerStaticFiles({
  /// Whether files should also be uploaded as code data. By default, files declared in static file handlers are
  /// uploaded as static data and are only served to end users; they cannot be read by the application. If enabled,
  /// uploads are charged against both your code and static data storage resource quotas.
  final pulumi.Input<bool?>? applicationReadable,

  /// Time a static file served by this handler should be cached by web proxies and browsers.
  /// A duration in seconds with up to nine fractional digits, terminated by 's'. Example "3.5s".
  /// Default is '0s'
  final pulumi.Input<String?>? expiration,

  /// HTTP headers to use for all responses from these URLs.
  /// An object containing a list of "key:value" value pairs.".
  final pulumi.Input<Map<String, String>?>? httpHeaders,

  /// MIME type used to serve all files served by this handler.
  /// Defaults to file-specific MIME types, which are derived from each file's filename extension.
  final pulumi.Input<String?>? mimeType,

  /// Path to the static files matched by the URL pattern, from the application root directory.
  /// The path can refer to text matched in groupings in the URL pattern.
  final pulumi.Input<String?>? path,

  /// Whether this handler should match the request if the file referenced by the handler does not exist.
  final pulumi.Input<bool?>? requireMatchingFile,

  /// Regular expression that matches the file paths for all files that should be referenced by this handler.
  final pulumi.Input<String?>? uploadPathRegex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationReadable': ?applicationReadable,
      'expiration': ?expiration,
      'httpHeaders': ?httpHeaders,
      'mimeType': ?mimeType,
      'path': ?path,
      'requireMatchingFile': ?requireMatchingFile,
      'uploadPathRegex': ?uploadPathRegex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationReadable: pulumi.decodeOptionalInput(
        map['applicationReadable'],
        pulumi.decodeBool,
      ),
      expiration: pulumi.decodeOptionalInput(
        map['expiration'],
        pulumi.decodeString,
      ),
      httpHeaders: pulumi.decodeOptionalInput(
        map['httpHeaders'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mimeType: pulumi.decodeOptionalInput(
        map['mimeType'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      requireMatchingFile: pulumi.decodeOptionalInput(
        map['requireMatchingFile'],
        pulumi.decodeBool,
      ),
      uploadPathRegex: pulumi.decodeOptionalInput(
        map['uploadPathRegex'],
        pulumi.decodeString,
      ),
    );
  }
}
