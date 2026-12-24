// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of the definition of a first party application of the Test Base package.
class FirstPartyAppDefinitionResponse {
  /// The architecture of a first party application of a Test Base Account.
  final pulumi.Input<String?>? architecture;

  /// The channel info of a first party application of a Test Base Account.
  final pulumi.Input<String?>? channel;

  /// Specifies how the first party applications should be inter-operated with user's application.
  final pulumi.Input<String?>? interopExecutionMode;

  /// The media name of a first party application of a Test Base Account.
  final pulumi.Input<String?>? name;

  /// The ring info of a first party application of a Test Base Account.
  final pulumi.Input<String?>? ring;

  /// Creates a new [FirstPartyAppDefinitionResponse].
  /// [architecture] The architecture of a first party application of a Test Base Account.
  /// [channel] The channel info of a first party application of a Test Base Account.
  /// [interopExecutionMode] Specifies how the first party applications should be inter-operated with user's application.
  /// [name] The media name of a first party application of a Test Base Account.
  /// [ring] The ring info of a first party application of a Test Base Account.
  new({
    this.architecture,
    this.channel,
    pulumi.Input<String?>? interopExecutionMode,
    this.name,
    this.ring,
  }) : interopExecutionMode =
           interopExecutionMode ??
           pulumi.Input.fromValue('firstPartyAppWithTests');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': ?architecture,
      'channel': ?channel,
      'interopExecutionMode': ?interopExecutionMode,
      'name': ?name,
      'ring': ?ring,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeOptionalInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      channel: pulumi.decodeOptionalInput(map['channel'], pulumi.decodeString),
      interopExecutionMode: pulumi.decodeOptionalInput(
        map['interopExecutionMode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ring: pulumi.decodeOptionalInput(map['ring'], pulumi.decodeString),
    );
  }
}
