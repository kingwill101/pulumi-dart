// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Common settings field for backup management
class const SettingsResponse({
  /// Workload compression flag. This has been added so that 'isSqlCompression'
  /// will be deprecated once clients upgrade to consider this flag.
  final pulumi.Input<bool?>? isCompression,

  /// SQL compression flag
  final pulumi.Input<bool?>? issqlcompression,

  /// TimeZone optional input as string. For example: TimeZone = "Pacific Standard Time".
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isCompression': ?isCompression,
      'issqlcompression': ?issqlcompression,
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isCompression: pulumi.decodeOptionalInput(
        map['isCompression'],
        pulumi.decodeBool,
      ),
      issqlcompression: pulumi.decodeOptionalInput(
        map['issqlcompression'],
        pulumi.decodeBool,
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
