// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes one input parameter of a function.
class const FunctionInputResponse({
  /// The (Azure Stream Analytics supported) data type of the function input parameter. A list of valid Azure Stream Analytics data types are described at https://msdn.microsoft.com/en-us/library/azure/dn835065.aspx
  final pulumi.Input<String?>? dataType,

  /// A flag indicating if the parameter is a configuration parameter. True if this input parameter is expected to be a constant. Default is false.
  final pulumi.Input<bool?>? isConfigurationParameter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataType': ?dataType,
      'isConfigurationParameter': ?isConfigurationParameter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataType: pulumi.decodeOptionalInput(
        map['dataType'],
        pulumi.decodeString,
      ),
      isConfigurationParameter: pulumi.decodeOptionalInput(
        map['isConfigurationParameter'],
        pulumi.decodeBool,
      ),
    );
  }
}
