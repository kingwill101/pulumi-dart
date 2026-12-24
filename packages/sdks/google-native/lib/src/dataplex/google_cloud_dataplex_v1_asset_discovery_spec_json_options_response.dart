// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describe JSON data format.
class const GoogleCloudDataplexV1AssetDiscoverySpecJsonOptionsResponse({
  /// Optional. Whether to disable the inference of data type for Json data. If true, all columns will be registered as their primitive types (strings, number or boolean).
  required final pulumi.Input<bool> disableTypeInference,

  /// Optional. The character encoding of the data. The default is UTF-8.
  required final pulumi.Input<String> encoding,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableTypeInference': disableTypeInference,
      'encoding': encoding,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableTypeInference: pulumi.decodeInput(
        map['disableTypeInference'],
        pulumi.decodeBool,
      ),
      encoding: pulumi.decodeInput(map['encoding'], pulumi.decodeString),
    );
  }
}
