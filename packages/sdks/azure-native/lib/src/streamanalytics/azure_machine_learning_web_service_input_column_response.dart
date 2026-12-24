// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes an input column for the Azure Machine Learning web service endpoint.
class const AzureMachineLearningWebServiceInputColumnResponse({
  /// The (Azure Machine Learning supported) data type of the input column. A list of valid  Azure Machine Learning data types are described at https://msdn.microsoft.com/en-us/library/azure/dn905923.aspx .
  final pulumi.Input<String?>? dataType,

  /// The zero based index of the function parameter this input maps to.
  final pulumi.Input<int?>? mapTo,

  /// The name of the input column.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataType': ?dataType,
      'mapTo': ?mapTo,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataType: pulumi.decodeOptionalInput(
        map['dataType'],
        pulumi.decodeString,
      ),
      mapTo: pulumi.decodeOptionalInput(map['mapTo'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
