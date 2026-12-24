// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'operating_system_types.dart';

/// Describes the properties of a gallery script definition.
class const GalleryScriptProperties({
  /// The description of this gallery script definition resource. This property is updatable.
  final pulumi.Input<String?>? description,

  /// The end of life date of the gallery Script Definition. This property can be used for decommissioning purposes. This property is updatable.
  final pulumi.Input<String?>? endOfLifeDate,

  /// The Eula agreement (End User License Agreement) for the gallery Script Definition.
  final pulumi.Input<String?>? eula,

  /// The privacy statement uri.
  final pulumi.Input<String?>? privacyStatementUri,

  /// The release note uri.
  final pulumi.Input<String?>? releaseNoteUri,

  /// This property allows you to specify the supported type of the OS that application is built for. Possible values are: **Windows,** **Linux.**
  required final pulumi.Input<OperatingSystemTypes> supportedOSType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'endOfLifeDate': ?endOfLifeDate,
      'eula': ?eula,
      'privacyStatementUri': ?privacyStatementUri,
      'releaseNoteUri': ?releaseNoteUri,
      'supportedOSType':
          pulumi.Input.mapInputValue<OperatingSystemTypes, String>(
            supportedOSType,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endOfLifeDate: pulumi.decodeOptionalInput(
        map['endOfLifeDate'],
        pulumi.decodeString,
      ),
      eula: pulumi.decodeOptionalInput(map['eula'], pulumi.decodeString),
      privacyStatementUri: pulumi.decodeOptionalInput(
        map['privacyStatementUri'],
        pulumi.decodeString,
      ),
      releaseNoteUri: pulumi.decodeOptionalInput(
        map['releaseNoteUri'],
        pulumi.decodeString,
      ),
      supportedOSType: pulumi.decodeEnumInput(
        map['supportedOSType'],
        OperatingSystemTypes.fromValue,
      ),
    );
  }
}
