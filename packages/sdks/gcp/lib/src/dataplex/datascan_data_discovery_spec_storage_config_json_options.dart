// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatascanDataDiscoverySpecStorageConfigJsonOptions({
  /// The character encoding of the data. The default is UTF-8.
  final pulumi.Input<String?>? encoding,

  /// Whether to disable the inference of data types for JSON data. If true, all columns are registered as their primitive types (strings, number, or boolean).
  final pulumi.Input<bool?>? typeInferenceDisabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encoding': ?encoding,
      'typeInferenceDisabled': ?typeInferenceDisabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encoding: pulumi.decodeOptionalInput(
        map['encoding'],
        pulumi.decodeString,
      ),
      typeInferenceDisabled: pulumi.decodeOptionalInput(
        map['typeInferenceDisabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
