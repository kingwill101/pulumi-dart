// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataTransferDataSourceEnrollmentParameter({
  /// (Output)
  /// All possible values for parameters with fixed list of options.
  final pulumi.Input<List<String>?>? allowedValues,

  /// (Output)
  /// If true, it should not be used in new transfers, and it should not be visible to users.
  final pulumi.Input<bool?>? deprecated,

  /// (Output)
  /// Parameter description.
  final pulumi.Input<String?>? description,

  /// (Output)
  /// User friendly parameter name.
  final pulumi.Input<String?>? displayName,

  /// (Output)
  /// Cannot be changed after initial transfer config creation. Applies only to custom data sources.
  final pulumi.Input<bool?>? immutable,

  /// (Output)
  /// For list parameters, the max size of the list.
  final pulumi.Input<int?>? maxListSize,

  /// (Output)
  /// For integer and double values specifies maximum allowed value.
  final pulumi.Input<double?>? maxValue,

  /// (Output)
  /// For integer and double values specifies minimum allowed value.
  final pulumi.Input<double?>? minValue,

  /// (Output)
  /// Parameter identifier.
  final pulumi.Input<String?>? paramId,

  /// (Output)
  /// Is parameter required.
  final pulumi.Input<bool?>? required,

  /// (Output)
  /// Parameter type.
  final pulumi.Input<String?>? type,

  /// (Output)
  /// Description of the requirements for this field, in case the user input does not fulfill the regex.
  final pulumi.Input<String?>? validationDescription,

  /// (Output)
  /// URL to a help document to further explain the naming requirements.
  final pulumi.Input<String?>? validationHelpUrl,

  /// (Output)
  /// Regular expression which can be used for parameter validation.
  final pulumi.Input<String?>? validationRegex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedValues': ?allowedValues,
      'deprecated': ?deprecated,
      'description': ?description,
      'displayName': ?displayName,
      'immutable': ?immutable,
      'maxListSize': ?maxListSize,
      'maxValue': ?maxValue,
      'minValue': ?minValue,
      'paramId': ?paramId,
      'required': ?required,
      'type': ?type,
      'validationDescription': ?validationDescription,
      'validationHelpUrl': ?validationHelpUrl,
      'validationRegex': ?validationRegex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedValues: pulumi.decodeOptionalInput(
        map['allowedValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deprecated: pulumi.decodeOptionalInput(
        map['deprecated'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      immutable: pulumi.decodeOptionalInput(
        map['immutable'],
        pulumi.decodeBool,
      ),
      maxListSize: pulumi.decodeOptionalInput(
        map['maxListSize'],
        pulumi.decodeInt,
      ),
      maxValue: pulumi.decodeOptionalInput(
        map['maxValue'],
        pulumi.decodeNumber,
      ),
      minValue: pulumi.decodeOptionalInput(
        map['minValue'],
        pulumi.decodeNumber,
      ),
      paramId: pulumi.decodeOptionalInput(map['paramId'], pulumi.decodeString),
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      validationDescription: pulumi.decodeOptionalInput(
        map['validationDescription'],
        pulumi.decodeString,
      ),
      validationHelpUrl: pulumi.decodeOptionalInput(
        map['validationHelpUrl'],
        pulumi.decodeString,
      ),
      validationRegex: pulumi.decodeOptionalInput(
        map['validationRegex'],
        pulumi.decodeString,
      ),
    );
  }
}
