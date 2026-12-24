// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ParserVersionInfo({
  /// Signifies if the parser is disabled for auto upgrade. If true, the parser
  /// will not be upgraded by the auto upgrade process.
  required final pulumi.Input<bool> autoUpgradeDisabled,

  /// (Output)
  /// The resource name of latest Parser for this logtype.
  /// Format:
  /// projects/{project}/locations/{region}/instances/{instance}/logTypes/{log_type}/parsers/{parser}/{id}
  final pulumi.Input<String?>? latestParser,

  /// (Output)
  /// The version for the latest available stable version of the parser.
  final pulumi.Input<String?>? latestParserVersion,

  /// (Output)
  /// Signifies if rollback is available for this parser version.
  final pulumi.Input<bool?>? rollbackAvailable,

  /// (Output)
  /// The version of the parser.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpgradeDisabled': autoUpgradeDisabled,
      'latestParser': ?latestParser,
      'latestParserVersion': ?latestParserVersion,
      'rollbackAvailable': ?rollbackAvailable,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUpgradeDisabled: pulumi.decodeInput(
        map['autoUpgradeDisabled'],
        pulumi.decodeBool,
      ),
      latestParser: pulumi.decodeOptionalInput(
        map['latestParser'],
        pulumi.decodeString,
      ),
      latestParserVersion: pulumi.decodeOptionalInput(
        map['latestParserVersion'],
        pulumi.decodeString,
      ),
      rollbackAvailable: pulumi.decodeOptionalInput(
        map['rollbackAvailable'],
        pulumi.decodeBool,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
