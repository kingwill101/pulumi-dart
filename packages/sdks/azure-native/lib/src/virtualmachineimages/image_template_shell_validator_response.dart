// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Runs the specified shell script during the validation phase (Linux). Corresponds to Packer shell provisioner. Exactly one of 'scriptUri' or 'inline' can be specified.
class ImageTemplateShellValidatorResponse {
  /// Array of shell commands to execute
  final pulumi.Input<List<String>?>? inline;

  /// Friendly Name to provide context on what this validation step does
  final pulumi.Input<String?>? name;

  /// URI of the shell script to be run for validation. It can be a github link, Azure Storage URI, etc
  final pulumi.Input<String?>? scriptUri;

  /// SHA256 checksum of the shell script provided in the scriptUri field
  final pulumi.Input<String?>? sha256Checksum;

  /// The type of validation you want to use on the Image. For example, "Shell" can be shell validation
  /// Expected value is 'Shell'.
  final pulumi.Input<String> type;

  /// Creates a new [ImageTemplateShellValidatorResponse].
  /// [inline] Array of shell commands to execute
  /// [name] Friendly Name to provide context on what this validation step does
  /// [scriptUri] URI of the shell script to be run for validation. It can be a github link, Azure Storage URI, etc
  /// [sha256Checksum] SHA256 checksum of the shell script provided in the scriptUri field
  /// [type] The type of validation you want to use on the Image. For example, "Shell" can be shell validation
  new({
    this.inline,
    this.name,
    this.scriptUri,
    pulumi.Input<String?>? sha256Checksum,
    required this.type,
  }) : sha256Checksum = sha256Checksum ?? pulumi.Input.fromValue('');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inline': ?inline,
      'name': ?name,
      'scriptUri': ?scriptUri,
      'sha256Checksum': ?sha256Checksum,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inline: pulumi.decodeOptionalInput(
        map['inline'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      scriptUri: pulumi.decodeOptionalInput(
        map['scriptUri'],
        pulumi.decodeString,
      ),
      sha256Checksum: pulumi.decodeOptionalInput(
        map['sha256Checksum'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
